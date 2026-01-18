<?php
include 'db_connect.php';

// 1. Get the text data (and default to empty string if missing)
$name = $_POST['product_name'] ?? '';
$category = $_POST['category'] ?? '';
$desc = $_POST['description'] ?? '';
$qty = $_POST['qty'] ?? 0;
$price = $_POST['unit_price'] ?? 0.0;
$status = "active";

// 2. Handle Image Upload (Safe Mode)
$imagePath = "";
if (isset($_FILES['product_image']['name']) && $_FILES['product_image']['name'] != "") {
    $targetDir = "uploads/";
    
    // Create folder if it doesn't exist
    if (!file_exists($targetDir)) {
        mkdir($targetDir, 0777, true);
    }

    $fileName = basename($_FILES["product_image"]["name"]);
    $targetFilePath = $targetDir . time() . "_" . $fileName;
    
    if(move_uploaded_file($_FILES["product_image"]["tmp_name"], $targetFilePath)){
        $imagePath = $targetFilePath;
    }
}

// 3. Insert into Database
try {
    $sql = "INSERT INTO tblproduct (product_name, category, description, qty, unit_price, product_image, status) VALUES (?, ?, ?, ?, ?, ?, ?)";
    $stmt = $conn->prepare($sql);
    $stmt->execute([$name, $category, $desc, $qty, $price, $imagePath, $status]);
    
    echo json_encode(["status" => "success"]);
} catch (Exception $e) {
    // If it crashes, tell the app WHY
    echo json_encode(["status" => "error", "message" => $e->getMessage()]);
}
?>