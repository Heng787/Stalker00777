<?php
// C:\xampp\htdocs\midterm_api\insert_product.php

header("Content-Type: application/json");
include 'db.php';

// Generic function to insert data
function insertData($conn, $table, $data) {
    $keys = implode(", ", array_keys($data));
    $values = ":" . implode(", :", array_keys($data));
    $sql = "INSERT INTO $table ($keys) VALUES ($values)";
    $stmt = $conn->prepare($sql);
    return $stmt->execute($data);
}

// Check if data is coming in
if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    $input = json_decode(file_get_contents('php://input'), true);

    $productData = [
        'product_name' => $input['product_name'],
        'category'     => $input['category'],
        'description'  => $input['description'],
        'qty'          => $input['qty'],
        'unit_price'   => $input['unit_price'],
        'product_image'=> $input['product_image'],
        'status'       => 'active'
    ];

    if (insertData($conn, 'tblproduct', $productData)) {
        echo json_encode(["message" => "Product Created Successfully"]);
    } else {
        echo json_encode(["message" => "Failed to create product"]);
    }
}
?>