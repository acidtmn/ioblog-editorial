<?php
/** Run with wp eval-file after installing the candidate theme. */
$queries = 0;
add_action( 'pre_get_posts', static function () use ( &$queries ) { ++$queries; } );
foreach ( array( null, array(), str_repeat( 'a', 201 ), str_repeat( 'a', 801 ) ) as $input ) {
	if ( array() !== ioblog_live_search_results( $input ) ) {
		throw new RuntimeException( 'Invalid search input was not rejected.' );
	}
}
if ( 0 !== $queries ) {
	throw new RuntimeException( 'Rejected searches reached WP_Query.' );
}
ioblog_live_search_results( 'editorial' );
if ( 1 !== $queries ) {
	throw new RuntimeException( 'Valid search did not reach WP_Query.' );
}
echo "PASS: search bounds, invalid types and valid query\n";
