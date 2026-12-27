<?php
/** Token contrast regression, not a replacement for rendered accessibility checks. */
require_once dirname( __DIR__, 2 ) . '/inc/design/presets.php';
function io_qa_luminance( $hex ) {
	$values = array_map( static function ( $v ) {
		$v = hexdec( $v ) / 255;
		return $v <= .04045 ? $v / 12.92 : ( ( $v + .055 ) / 1.055 ) ** 2.4;
	}, str_split( substr( $hex, 1 ), 2 ) );
	return .2126 * $values[0] + .7152 * $values[1] + .0722 * $values[2];
}
$checks = 0;
foreach ( Ioblog_Design_Presets::colors() as $id => $colors ) {
	foreach ( array( 'light', 'dark' ) as $scheme ) {
		$pairs = array( array( 'text', 'bg', 4.5 ), array( 'text', 'surface', 4.5 ), array( 'muted', 'surface', 4.5 ), array( 'button_text', 'accent', 4.5 ), array( 'focus', 'surface', 3 ) );
		foreach ( $pairs as list( $fg, $bg, $minimum ) ) {
			$a = io_qa_luminance( $colors[ $scheme . '_' . $fg ] );
			$b = io_qa_luminance( $colors[ $scheme . '_' . $bg ] );
			$ratio = ( max( $a, $b ) + .05 ) / ( min( $a, $b ) + .05 );
			if ( $ratio < $minimum ) { throw new RuntimeException( "$id/$scheme/$fg:$bg contrast $ratio" ); }
			++$checks;
		}
	}
}
echo "PASS: $checks palette contrast pairs\n";
