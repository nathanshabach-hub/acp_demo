<?php
$baseDir = dirname(dirname(__FILE__));

return [
    'plugins' => [
        'AkkaFacebook' => $baseDir . '/plugins/AkkaFacebook/',
        'Migrations' => $baseDir . '/vendor/cakephp/migrations/',
    ],
];
