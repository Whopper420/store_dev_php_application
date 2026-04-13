<?php

$requestUri = parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH);
echo "<h1>" . "Veikals" . "<h1>";

require __DIR__ . '/../db/DB.php';
require __DIR__ . '/../src/controllers/CustomerController.php';
echo "konnekted suksesfuley";

if ($requestUri === "/customers") {
    CustomerController::index();
}