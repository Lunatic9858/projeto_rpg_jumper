<?php
// ==========================================
// CONEXÃO COM O BANCO DE DADOS DA GUILDA
// ==========================================

$servidor = "localhost"; // Onde o cofre está (nosso próprio PC)
$usuario  = "root";      // Usuário mestre padrão do XAMPP
$senha    = "";          // O XAMPP vem sem senha por padrão
$banco    = "jumper_rpg"; // O nome exato do banco que criamos

// A Ponte: Tenta estabelecer a conexão
$conexao = mysqli_connect($servidor, $usuario, $senha, $banco);

// Verifica se a ponte caiu (tratamento de erro)
if (!$conexao) {
    die("A ponte com a Guilda caiu! Erro: " . mysqli_connect_error());
}
// Conexão silenciosa — nada de echo aqui. A ponte está de pé.
?>