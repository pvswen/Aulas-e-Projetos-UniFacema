<?php

function maisculo($string){

$string= strtoupper($string);
$string = str_replace("á","Á",$string);
$string = str_replace("é","É",$string);
$string = str_replace("í","Í",$string);
$string = str_replace("ó","Ó",$string);
$string = str_replace("ú","Ú",$string);
$string = str_replace("â","Â",$string);
$string = str_replace("ê","Ê",$string);
$string = str_replace("ô","Ô",$string);
$string = str_replace("î","Î",$string);
$string = str_replace("Û","U",$string);
$string = str_replace("ã","Ã",$string);
$string = str_replace("õ","Õ",$string);
$string = str_replace("ç","Ç",$string);
$string = str_replace("á","Á",$string);
$string = str_replace("à","À",$string);

return $string;

}

$nome = "Pedro Vinícius Barros Nogueira";
$nome_m = maisculo ($nome);

echo "O nome do rapaz é $nome_m";

////////Questão da Sala////

function custo($distancia){
    $total = $distancia * $custo ;
    return $total;
}

$custo = 10;
$distancia = 20;
$produto = 100;

echo ' O custo do envio será ' $distancia + $custo;



?>