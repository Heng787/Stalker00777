<?php
include 'db_connect.php';
$stmt = $conn->prepare("SELECT * FROM tblproduct ORDER BY product_id DESC");
$stmt->execute();
$result = $stmt->fetchAll(PDO::FETCH_ASSOC);
echo json_encode($result);
?>