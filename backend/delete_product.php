<?php
include 'db_connect.php';
$id = $_POST['product_id'];
$stmt = $conn->prepare("DELETE FROM tblproduct WHERE product_id = ?");
$stmt->execute([$id]);
echo json_encode(["status" => "deleted"]);
?>