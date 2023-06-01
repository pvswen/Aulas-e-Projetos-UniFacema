<?php

////////Pedro Vinicius - 23118125///////
//////Ana Cibely - 23118073 /////////
/////Celiomar - 23118069 /////

$servername = "localhost";
$username = "root";
$password ="";
$dbname = "registro_usuarios";
$conn = mysqli_connect($servername, $username, $password, $dbname);

$conn = new mysqli($servername, $username, $password, $dbname);


if ($conn->connect_error) {
    die("Conexão falhou: " . $conn->connect_error);
}



?>