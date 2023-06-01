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

?>