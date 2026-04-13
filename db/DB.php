<?php

Class DB {
    static $pdo = null;

    public static function connect() {
        $servername = "172.18.64.1";
        $username = "store_app";
        $password = "password";
        $dbname = "store_dev";

        $pdo = new mysqli($servername, $username, $password, $dbname);
        if ($pdo->connect_error) {
            die("Connection failed: " . $pdo->connect_error);
        }
        return $pdo;
    }
     public static function query($sql) {
        $conn = self::connect();
        return $conn->query($sql);
    }
}