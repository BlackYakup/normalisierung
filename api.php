<?php

$conn = new mysqli(
    "localhost",
    "root",
    "",
    "online_shop"
);

if($conn->connect_error){
    die("Verbindung fehlgeschlagen");
}

$sql = "SELECT * FROM normalisierte_bestelldatei";

$result = $conn->query($sql);

$data = [];

while($row = $result->fetch_assoc()){
    $data[] = $row;
}

header("Content-Type: application/json");

echo json_encode($data);

$conn->close();