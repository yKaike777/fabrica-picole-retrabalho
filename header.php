<?php
session_start();

define('DB_HOST','127.0.0.1');
define('DB_NAME','picole_manager');
define('DB_USER','root');
define('DB_PASS',''); 

try {
    $pdo = new PDO("mysql:host=".DB_HOST.";dbname=".DB_NAME.";charset=utf8mb4", DB_USER, DB_PASS, [
        PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
        PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
    ]);
} catch (Exception $e) {
    die("Erro conexão DB: ".$e->getMessage());
}

function e($v){ return htmlspecialchars($v, ENT_QUOTES); }

?>
<!doctype html>
<html lang="pt-br">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width,initial-scale=1">
  <title>Fábrica de Picolé</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <script src="https://cdn.jsdelivr.net/npm/chart.js@4.3.0/dist/chart.umd.min.js"></script>
</head>
<body style="display: flex; justify-content: space-between; flex-direction: column; height: 100dvh; overflow-x: hidden;">
<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
  <div class="container">
    <a class="navbar-brand" href="index.php">Fábrica Picolé</a>
    <div class="collapse navbar-collapse">
      <ul class="navbar-nav me-auto">
        <li class="nav-item"><a class="nav-link" href="index.php">Picolés</a></li>
        <li class="nav-item"><a class="nav-link" href="cadastro_picole.php">Cadastrar Picolé</a></li>
        <li class="nav-item"><a class="nav-link" href="cadastro_revendedor.php">Cadastrar Revendedor</a></li>
        <li class="nav-item"><a class="nav-link" href="nota_fiscal.php">Emitir Nota Fiscal</a></li>
        <li class="nav-item"><a class="nav-link" href="relatorio_vendas.php">Relatórios</a></li>
      </ul>
    </div>
  </div>
</nav>
<div class="content mb-5" style="width: 100%; margin: 0; display: flex; flex-direction: column; flex-grow: 1;">
