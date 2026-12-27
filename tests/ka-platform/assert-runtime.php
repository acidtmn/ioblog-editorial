<?php
// Проверяем реальную установленную тему, не меняя содержимое её пакета.
if ( ! defined( 'DISABLE_WP_CRON' ) || ! DISABLE_WP_CRON || ! defined( 'WP_HTTP_BLOCK_EXTERNAL' ) || ! WP_HTTP_BLOCK_EXTERNAL || ! in_array( wp_parse_url( home_url(), PHP_URL_HOST ), array( 'localhost', '127.0.0.1', '[::1]' ), true ) ) { throw new RuntimeException( 'Isolated QA only' ); }
if ( wp_get_theme()->get( 'Version' ) !== $args[0] ) { throw new RuntimeException( 'Theme version mismatch' ); }
$pro = $args[1] !== 'none';
if ( ioblog_has_pro() !== $pro ) { throw new RuntimeException( 'Free/Pro composition mismatch' ); }
if ( $pro && IOBLOG_PRO_VERSION !== $args[1] ) { throw new RuntimeException( 'Pro version mismatch' ); }
if ( get_option( 'ioblog_pro_license_key', '' ) ) { throw new RuntimeException( 'Matrix must not use an activation key' ); }
$value = hash( 'sha256', serialize( array( get_option( 'ioblog_settings' ), get_theme_mods() ) ) );
if ( isset( $args[2] ) && $args[2] !== $value ) { throw new RuntimeException( 'Settings changed during upgrade/rollback' ); }
echo wp_json_encode( array( 'theme' => $args[0], 'pro' => $args[1], 'settingsHash' => $value, 'php' => PHP_VERSION, 'wordpress' => $GLOBALS['wp_version'], 'activationRequired' => false ) ) . "\n";
