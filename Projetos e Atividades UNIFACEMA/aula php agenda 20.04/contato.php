<?php
include('database.php');

$nome = "Maria José";
$telefone = "1234-5678";
$endereco_id = 1;

$comando = "Insert into contato (nome, telefone, endereco_id)";
$comando .=" VALUES ('$nome', '$telefone', '$endereco_id')";

$res = mysqli_query($con, $comando);
if ($res){
echo "<br/>Incluisão realizada com sucesso";
}else{
    echo "<br/>Erro: ".mysqli_error($con);
}

mysqli_close($con);
?>