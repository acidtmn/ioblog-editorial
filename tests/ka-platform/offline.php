<?php
// Учебный WordPress не отправляет HTTP-запросы, письма и телеметрию наружу.
add_filter( 'pre_http_request', static function () { return new WP_Error( 'qa_offline', 'Isolated QA transport' ); }, 100000, 3 );
add_filter( 'pre_wp_mail', '__return_false' );
