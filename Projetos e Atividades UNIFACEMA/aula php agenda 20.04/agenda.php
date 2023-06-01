<?php 

$con = mysqli_connect ("localhost", "root", "");
if (!$con) {

    die("Erro:" .mysqli_error($con));
}

echo "Conexão estabelecida com sucesso.";

if (! mysqli_select_db($con, "agenda")) {
    die ("Erro:".mysqli_error($con));
}
echo "<br/>Banco selecionado com sucesso";


$rua = "Rua Flores";
$cidade = "Natal";
$cep = "59000-000";

$comando = "Insert into endereco (rua, cidade, cep)";
$comando .=" VALUES('$rua', '$cidade', '$cep')";

$res = mysqli_query($con, $comando);
if ($res){
    echo "<br/>Inclusão realizada com sucesso";
}else{
    echo "<br/>Erro: ".mysqli_error($con);
}

mysqli_close($con);
?>
