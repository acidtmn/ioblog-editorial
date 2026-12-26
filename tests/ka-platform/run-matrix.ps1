param([string]$Runtime, [string]$Packages, [string]$PrivateChecks, [string]$Sdk, [string]$Subnet)
$ErrorActionPreference = 'Stop'
$env:IO_QA_RUNTIME=$Runtime
$env:IO_QA_PACKAGES=$Packages
$env:IO_QA_CHECKS=$PSScriptRoot
$env:IO_QA_PRIVATE=$PrivateChecks
$env:IO_QA_SDK=$Sdk
$env:IO_QA_SUBNET=$Subnet
$compose=Join-Path $PSScriptRoot 'compose.yaml'
function WP([string[]]$Arguments) {
    $output=& docker compose -p ioblog-ka-isolated -f $compose run --rm -T cli wp @Arguments --allow-root
    if($LASTEXITCODE -ne 0){throw "WordPress QA failed: $($Arguments[0])"}
    return ($output -join "`n")
}
$results=@()
foreach($pro in @('none','1.10.3','1.11.0')){
    if($pro -eq 'none') { WP @('plugin','deactivate','--all')|Out-Null }
    else { WP @('plugin','install',"/packages/ioblog-editorial-pro-$pro.zip",'--force','--activate')|Out-Null }
    WP @('theme','install','/packages/ioblog-editorial-1.14.1.zip','--force','--activate')|Out-Null
    WP @('eval','update_option("ioblog_settings", array("hero_title"=>"QA settings", "ad_home_code"=>"<b>QA-only</b>")); set_theme_mod("qa_preserved", "before-upgrade");')|Out-Null
    $before=WP @('eval-file','/checks/assert-runtime.php','1.14.1',$pro)|ConvertFrom-Json
    $results+=$before
    foreach($version in @('1.14.2','1.14.1')){
        WP @('theme','install',"/packages/ioblog-editorial-$version.zip",'--force')|Out-Null
        $results+=(WP @('eval-file','/checks/assert-runtime.php',$version,$pro,$before.settingsHash)|ConvertFrom-Json)
    }
}
$results | ConvertTo-Json -Depth 8 | Set-Content -LiteralPath "$Runtime/matrix.json" -Encoding utf8
Write-Output "PASS matrix: $($results.Count) installations; offline, settings and rollback"
