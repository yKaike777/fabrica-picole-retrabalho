<?php
require_once 'header.php';
?>

<link rel="stylesheet" href="snow.css">
<div class="snow-container">
    <?php for($i=0; $i<50; $i++): ?>
    <div class="snowflake" style="left: <?= rand(1,100) ?>%; animation-duration: <?= rand(5,15) ?>s; animation-delay: <?= rand(0,10) ?>s; opacity: <?= rand(5,10)/10 ?>; font-size: <?= rand(10,25) ?>px;">❅</div>
    <?php endfor; ?>
</div>
<?php



$stmt = $pdo->query("
  SELECT p.*, s.nome AS sabor_nome, te.nome AS embalagem_nome
  FROM picoles p
  LEFT JOIN sabores s ON s.id = p.sabor_id
  LEFT JOIN tipos_embalagem te ON te.id = p.tipo_embalagem_id
  ORDER BY p.id DESC
");
$picoles = $stmt->fetchAll();
?>

<div id="carouselExampleIndicators" class="carousel slide">
  <div class="carousel-indicators">
    <button type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide-to="0" class="active" aria-current="true" aria-label="Slide 1"></button>
    <button type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide-to="1" aria-label="Slide 2"></button>
    <button type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide-to="2" aria-label="Slide 3"></button>
  </div>
  <div class="carousel-inner">
    <div class="carousel-item active">
      <img src="img/picole_banner.jpg" class="d-block" style="width: 100%; height: 350px;">
    </div>
    <div class="carousel-item">
      <img src="img/picole_banner_2.jpg" class="d-block" style="width: 100%; height: 350px;">
    </div>
    <div class="carousel-item">
      <img src="img/FELIZ.jpg" class="d-block" style="width: 100%; height: 350px;">
    </div>
  </div>
  <button class="carousel-control-prev" type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide="prev">
    <span class="carousel-control-prev-icon" aria-hidden="true"></span>
    <span class="visually-hidden">Previous</span>
  </button>
  <button class="carousel-control-next" type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide="next">
    <span class="carousel-control-next-icon" aria-hidden="true"></span>
    <span class="visually-hidden">Next</span>
  </button>
</div>

<div class="container mt-5">
  <div class="d-flex justify-content-between align-items-center mb-3">
    <h3>Picolés</h3>
    <a class="btn btn-success" href="cadastro_picole.php">Novo Picolé</a>
  </div>

  <table class="table table-striped">
    <thead>
      <tr>
        <th>Código</th>
        <th>Nome</th>
        <th>Tipo</th>
        <th>Sabor</th>
        <th>Embalagem</th>
        <th>Preço</th>
      </tr>
    </thead>
    <tbody>
      <?php foreach($picoles as $p): ?>
      <tr>
        <td><?= e($p['codigo']) ?></td>
        <td><?= e($p['nome']) ?></td>
        <td><?= e($p['tipo']) ?></td>
        <td><?= e($p['sabor_nome']) ?></td>
        <td><?= e($p['embalagem_nome']) ?></td>
        <td>R$ <?= number_format($p['preco_venda'],2,',','.') ?></td>
      </tr>
      <?php endforeach; ?>
    </tbody>
  </table>
</div>


<?php require_once 'footer.php'; ?>
