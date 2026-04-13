<?php

Class CustomerController{
    
    public static function index() {
            $sql = "SELECT c.client_id, c.first_name, c.last_name, o.order_id, o.status, o.comment 
            FROM clients c 
            LEFT JOIN orders o ON c.client_id = o.client_id
            ORDER BY c.client_id, o.order_id";
            $result = DB::query($sql);

            if ($result->num_rows > 0) {
            echo "<h3>Clients</h3>";
            while ($row = $result->fetch_assoc()) {
                echo $row['client_id'] . " - " . $row['first_name'] . " " . $row['last_name'] 
                    . "  " . $row['order_id'] . "  " . $row['status'] 
                    . "  " . $row['comment'] . "<br><br>";
            }
            } else {
                echo "No clients found<br>";
            }
    }
}