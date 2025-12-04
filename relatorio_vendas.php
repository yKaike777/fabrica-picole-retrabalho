<?php
require_once 'header.php';

$sql = "
SELECT DATE_FORMAT(nf.data_emissao, '%Y-%m') AS mes, p.tipo, SUM(nfi.quantidade) AS total_unidades, SUM(nfi.subtotal) AS receita
FROM notas_fiscais nf
JOIN nota_fiscal_itens nfi ON nfi.nota_fiscal_id = nf.id
JOIN lotes_producao lp ON lp.id = nfi.lote_producao_id
JOIN picoles p ON p.id = lp.picole_id
GROUP BY mes, p.tipo
ORDER BY mes DESC, p.tipo
LIMIT 36
";
$rows = $pdo->query($sql)->fetchAll();

$data_for_chart = [];
$labels = [];
foreach($rows as $r){
    $labels[] = $r['mes'];
}
$labels = array_values(array_unique($labels));
$types = array_values(array_unique(array_column($rows,'tipo')));
$series = [];
foreach($types as $t){
    $series[$t] = array_fill(0, count($labels), 0);
}
foreach($rows as $r){
    $mi = array_search($r['mes'], $labels);
    $series[$r['tipo']][$mi] = (int)$r['total_unidades'];
}

$rank = $pdo->query("
  SELECT r.razao_social, SUM(nfi.quantidade) AS total_unidades, SUM(nfi.subtotal) AS faturamento
  FROM revendedores r
  JOIN notas_fiscais nf ON nf.revendedor_id = r.id
  JOIN nota_fiscal_itens nfi ON nfi.nota_fiscal_id = nf.id
  GROUP BY r.id
  ORDER BY faturamento DESC
  LIMIT 20
")->fetchAll();
?>

<div class="row p-5">
  <div class="col-md-12">
    <h4>Relatórios</h4>

    <h5>Vendas mensais por tipo de picolé</h5>
    <canvas id="vendasChart" height="120"></canvas>

    <hr>
    <h5>Ranking de revendedores (por faturamento)</h5>
    <table class="table table-sm table-striped">
      <thead><tr><th>Revendedor</th><th>Unidades</th><th>Faturamento (R$)</th></tr></thead>
      <tbody>
        <?php foreach($rank as $r): ?>
          <tr>
            <td><?= e($r['razao_social']) ?></td>
            <td><?= e($r['total_unidades']) ?></td>
            <td>R$ <?= number_format($r['faturamento'],2,',','.') ?></td>
          </tr>
        <?php endforeach; ?>
      </tbody>
    </table>

    <hr>
    <h5>Dados de suporte (tabela)</h5>
    <table class="table table-sm">
      <thead><tr><th>Mês</th><th>Tipo</th><th>Unidades</th><th>Receita</th></tr></thead>
      <tbody>
        <?php foreach($rows as $r): ?>
          <tr>
            <td><?= e($r['mes']) ?></td>
            <td><?= e($r['tipo']) ?></td>
            <td><?= e($r['total_unidades']) ?></td>
            <td>R$ <?= number_format($r['receita'],2,',','.') ?></td>
          </tr>
        <?php endforeach; ?>
      </tbody>
    </table>
  </div>
</div>

<script>
const labels = <?= json_encode($labels) ?>;
const series = <?= json_encode($series) ?>;
const types = <?= json_encode(array_keys($series)) ?>;

const datasets = types.map((t, idx) => {
  return {
    label: t,
    data: series[t],
    tension: 0.3,
  };
});

const ctx = document.getElementById('vendasChart').getContext('2d');
new Chart(ctx, {
  type: 'line',
  data: { labels, datasets },
  options: {
    responsive: true,
    scales: {
      y: { beginAtZero: true }
    }
  }
});
</script>

<?php require_once 'footer.php'; ?>
