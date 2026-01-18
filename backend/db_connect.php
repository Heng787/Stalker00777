<?php
$host = "localhost";
$db   = "midtermdb";
$user = "postgres";  // Default user for pgAdmin
$pass = "YOUR_DB_PASSWORD"; // <--- IMPORTANT: PUT YOUR PGADMIN PASSWORD HERE

try {
    $conn = new PDO("pgsql:host=$host;dbname=$db", $user, $pass);
    $conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
} catch (PDOException $e) {
    echo "Connection failed: " . $e->getMessage();
    exit;
}
?>