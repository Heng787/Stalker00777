<?php
include 'db_connect.php';

// If ID is not provided, exit
if (!isset($_POST['product_id'])) die(json_encode(["error" => "No ID"]));

$id = $_POST['product_id'];
$name = $_POST['product_name'];
$category = $_POST['category'];
$desc = $_POST['description'];
$qty = $_POST['qty'];
$price = $_POST['unit_price'];

// Check if a new image was uploaded
if (isset($_FILES['product_image']['name']) && $_FILES['product_image']['name'] != "") {
    $targetDir = "uploads/";
    $fileName = basename($_FILES["product_image"]["name"]);
    $targetFilePath = $targetDir . time() . "_" . $fileName;
    move_uploaded_file($_FILES["product_image"]["tmp_name"], $targetFilePath);
    
    // Update with new image
    $sql = "UPDATE tblproduct SET product_name=?, category=?, description=?, qty=?, unit_price=?, product_image=? WHERE product_id=?";
    $stmt = $conn->prepare($sql);
    $stmt->execute([$name, $category, $desc, $qty, $price, $targetFilePath, $id]);
} else {
    // Update without changing image
    $sql = "UPDATE tblproduct SET product_name=?, category=?, description=?, qty=?, unit_price=? WHERE product_id=?";
    $stmt = $conn->prepare($sql);
    $stmt->execute([$name, $category, $desc, $qty, $price, $id]);
}

echo json_encode(["status" => "success"]);
?>