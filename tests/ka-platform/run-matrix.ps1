param([string]$Runtime, [string]$Packages, [string]$PrivateChecks, [string]$Sdk, [string]$Subnet, [string]$BaseUrl, [string]$UISession, [string]$CandidateVersion, [string]$CandidateProVersion, [string]$ProjectName = 'ioblog-ka-isolated')
$ErrorActionPreference = 'Stop'
if ($ProjectName -cnotmatch '^[a-z0-9][a-z0-9_-]{0,62}$') { throw 'Invalid isolated Compose project name' }
$env:IO_QA_RUNTIME=$Runtime
$env:IO_QA_PACKAGES=$Packages
$env:IO_QA_CHECKS=$PSScriptRoot
$env:IO_QA_PRIVATE=$PrivateChecks
$env:IO_QA_SDK=$Sdk
$env:IO_QA_SUBNET=$Subnet
$compose=Join-Path $PSScriptRoot 'compose.yaml'
if ($UISession -and !$BaseUrl) { throw 'UISession requires BaseUrl' }
if ($BaseUrl) {
    $uri = [uri]$BaseUrl
    if (!$uri.IsAbsoluteUri -or $uri.Scheme -notin 'http','https' -or $uri.Host -notin '127.0.0.1','[::1]' -or $uri.UserInfo -or $uri.Query -or $uri.Fragment) {
        throw 'BaseUrl must be an absolute loopback IP URL without credentials, query or fragment'
    }
    if (!$UISession) { $UISession = 'ioblog-qa' }
    if ($UISession -cnotmatch '^[a-z0-9-]{1,24}$') { throw 'Invalid UISession prefix' }
    $uiRoot = Join-Path (Resolve-Path -LiteralPath $Runtime).Path ("ui-" + [guid]::NewGuid().ToString('N'))
    $npx = (Get-Command npx.cmd,npx -ErrorAction SilentlyContinue | Select-Object -First 1).Source
    if (!$npx) { throw 'Missing npx' }
}
function Test-PublicUI([string]$variant) {
    $dir = (New-Item -ItemType Directory -Path (Join-Path $uiRoot $variant) -Force).FullName
    $session = "$UISession-$([guid]::NewGuid().ToString('N').Substring(0,8))"
    $cli = @('--offline','--no','@playwright/cli',"-s=$session")
    $script = (Get-Content -LiteralPath (Join-Path $PSScriptRoot 'ui-check.cjs') -Raw).Replace('__QA_CONFIG__', (@{base=$uri.AbsoluteUri; dir=$dir.Replace('\','/')} | ConvertTo-Json -Compress))
    Push-Location -LiteralPath $dir
    try {
        $script | Set-Content ui-run.cjs -Encoding utf8
        & $npx @cli open about:blank
        if ($LASTEXITCODE) { throw 'Cannot open isolated QA session' }
        $log = & $npx @cli run-code --filename=ui-run.cjs
        $code = $LASTEXITCODE
        $log | Set-Content result.log -Encoding utf8
        if ($code -or !($log -match '^.*"IOBLOG_UI_PASS".*$') -or ($log -match '^### Error')) { throw "UI failed: $dir/result.log" }
    } finally {
        try { & $npx @cli close } finally { Pop-Location }
    }
}
function WP([string[]]$Arguments) {
    $output=& docker compose -p $ProjectName -f $compose run --rm -T cli wp @Arguments --allow-root
    if($LASTEXITCODE -ne 0){throw "WordPress QA failed: $($Arguments[0])"}
    return ($output -join "`n")
}
$results=@()
$baselineVersion = if ($CandidateVersion) { '1.14.2' } else { '1.14.1' }
$upgradeVersion = if ($CandidateVersion) { $CandidateVersion } else { '1.14.2' }
$proVersions = @('none','1.10.3','1.11.0')
if ($CandidateProVersion) { $proVersions += $CandidateProVersion }
foreach($pro in $proVersions){
    if($pro -eq 'none') { WP @('plugin','deactivate','--all')|Out-Null }
    else { WP @('plugin','install',"/packages/ioblog-editorial-pro-$pro.zip",'--force','--activate')|Out-Null }
    WP @('theme','install',"/packages/ioblog-editorial-$baselineVersion.zip",'--force','--activate')|Out-Null
    WP @('eval','update_option("ioblog_settings", array("hero_title"=>"QA settings", "ad_home_code"=>"<b>QA-only</b>")); set_theme_mod("qa_preserved", "before-upgrade");')|Out-Null
    $before=WP @('eval-file','/checks/assert-runtime.php',$baselineVersion,$pro)|ConvertFrom-Json
    $results+=$before
    foreach($version in @($upgradeVersion,$baselineVersion)){
        WP @('theme','install',"/packages/ioblog-editorial-$version.zip",'--force')|Out-Null
        $results+=(WP @('eval-file','/checks/assert-runtime.php',$version,$pro,$before.settingsHash)|ConvertFrom-Json)
        if ($BaseUrl -and $version -eq $upgradeVersion) { Test-PublicUI $pro }
    }
}
$results | ConvertTo-Json -Depth 8 | Set-Content -LiteralPath "$Runtime/matrix.json" -Encoding utf8
Write-Output "PASS matrix: $($results.Count) installations; offline, settings and rollback"
