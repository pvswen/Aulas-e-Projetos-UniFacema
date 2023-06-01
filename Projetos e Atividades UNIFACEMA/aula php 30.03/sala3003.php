<?php

function dobro($valor)
{
    $valor = 2 * $valor;
    return $valor;
}
function duplica(&$valor)
{
    $valor = 2 * $valor;
}

$valor = 5;

echo dobro  ($valor);

echo $valor . '<br>';

duplica ($valor);

echo $valor;

/////////////////////////

function capital($capital, $estado = " Um estado brasileiro")
{
    echo " $estado, capital: $capital<br>";
}
capital("Natal", "RN");
capital("Belo Horizonte", "MG");
capital("Goiânia");

///////////////////////////////

class Loja
{

    var $itens;
    function adiciona ($codigo,$quantidade){
        if(isset($this->itens[$codigo])){
        $this->itens[$codigo] += $quantidade;
        }else{
        $this->itens[$codigo] = $quantidade;
    }
}
    function remove($codigo,$quantidade) {
        if ($this->itens[$codigo] > $quantidade){
            $this->itens[$codigo] -= $quantidade;
            return true; 
        }

    else{
        return false;
    }
}
}



$estoque = new Loja;
$estoque -> adiciona(" bermuda", 2);
$estoque -> adiciona(" camiseta", 3);

echo " A loja já possui" .$estoque->itens[" bermuda"] ." bermudas. <br>";
echo " A loja já possui" .$estoque->itens[" camiseta"] ." camisetas. <br>";



?>