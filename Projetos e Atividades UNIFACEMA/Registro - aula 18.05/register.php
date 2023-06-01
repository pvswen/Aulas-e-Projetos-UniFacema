<?php

////////Pedro Vinicius - 23118125///////
//////Ana Cibely - 23118073 /////////
/////Celiomar - 23118069 /////

include('conexao.php');

////Dados do formulario////
$nome = $_POST['nome'];
$email = $_POST['email'];
$senha = $_POST['senha'];

$sql = "INSERT INTO usuarios (nome, email, senha) VALUES ('$nome', '$email', '$senha')";

if ($conn->connect_error) {
  die("Falha na conexão com o banco de dados: " . $conn->connect_error);
}

if ($conn->query($sql) === TRUE) {
  echo "Dados inseridos com sucesso!";
}else{
  echo "Erro ao inserir os dados: " . $conn->error;
}
$conn->close();

?>