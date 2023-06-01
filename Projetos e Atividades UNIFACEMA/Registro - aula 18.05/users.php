<?php

////////Pedro Vinicius - 23118125///////
//////Ana Cibely - 23118073 /////////
/////Celiomar - 23118069 /////

include('conexao.php');

$sql =("SELECT * FROM usuarios");

mysqli_set_charset($conn, 'utf8');
$resultado = mysqli_query($conn,$sql);

if($conn -> error){
    die('Erro na seleção ' .$conn ->
    error); 
}    

    $data = array();
    while($row = $resultado -> fetch_assoc()){
    $data[] = $row;
}

header('Content-Type: application/Json',true);
   echo json_encode($data);

   $conn->close();


?>