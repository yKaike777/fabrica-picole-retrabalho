<?php
require_once 'header.php';

$revendedores = $pdo->query("SELECT id, razao_social FROM revendedores ORDER BY razao_social")->fetchAll();
$lotes = $pdo->query("SELECT lp.id, lp.codigo_lote, p.nome AS picole_nome, lp.quantidade_disponivel FROM lotes_producao lp JOIN picoles p ON p.id = lp.picole_id WHERE lp.quantidade_disponivel > 0 ORDER BY lp.data_producao DESC")->fetchAll();

$errors = [];
$success = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $numero = trim($_POST['numero'] ?? '');
    $serie = trim($_POST['serie'] ?? '');
    $data_emissao = $_POST['data_emissao'] ?? date('Y-m-d');
    $revendedor_id = $_POST['revendedor_id'] ?? null;
    $items = $_POST['item_lote'] ?? [];
    $qts = $_POST['item_qt'] ?? [];
    $precos = $_POST['item_preco'] ?? [];

    if (!$numero || !$revendedor_id || empty($items)) $errors[] = "Número, revendedor e pelo menos 1 item são obrigatórios.";

    $total = 0;
    $itens_validos = [];
    foreach($items as $i => $lote_id) {
        $qty = intval($qts[$i] ?? 0);
        $price = floatval($precos[$i] ?? 0);
        if ($lote_id && $qty > 0) {
            $row = $pdo->prepare("SELECT quantidade_disponivel FROM lotes_producao WHERE id = ?");
            $row->execute([$lote_id]);
            $lp = $row->fetch();
            if (!$lp) { $errors[] = "Lote inválido."; break; }
            if ($qty > $lp['quantidade_disponivel']) { $errors[] = "Quantidade maior que disponibilidade no lote."; break; }
            $subtotal = $qty * $price;
            $total += $subtotal;
            $itens_validos[] = ['lote'=>$lote_id, 'qty'=>$qty, 'price'=>$price, 'subtotal'=>$subtotal];
        }
    }

    if (empty($errors)) {
        try {
            $pdo->beginTransaction();
            $ins = $pdo->prepare("INSERT INTO notas_fiscais (numero,serie,data_emissao,revendedor_id,total) VALUES (?,?,?,?,?)");
            $ins->execute([$numero,$serie,$data_emissao,$revendedor_id,$total]);
            $nota_id = $pdo->lastInsertId();

            $insItem = $pdo->prepare("INSERT INTO nota_fiscal_itens (nota_fiscal_id, lote_producao_id, quantidade, preco_unitario, subtotal) VALUES (?,?,?,?,?)");
            $updLote = $pdo->prepare("UPDATE lotes_producao SET quantidade_disponivel = quantidade_disponivel - ? WHERE id = ?");
            foreach($itens_validos as $it) {
                $insItem->execute([$nota_id, $it['lote'], $it['qty'], $it['price'], $it['subtotal']]);
                $updLote->execute([$it['qty'], $it['lote']]);
            }
            $pdo->commit();
            $success = "Nota fiscal emitida. Total R$ ". number_format($total,2,',','.');
            $lotes = $pdo->query("SELECT lp.id, lp.codigo_lote, p.nome AS picole_nome, lp.quantidade_disponivel FROM lotes_producao lp JOIN picoles p ON p.id = lp.picole_id WHERE lp.quantidade_disponivel > 0 ORDER BY lp.data_producao DESC")->fetchAll();
        } catch (Exception $e) {
            $pdo->rollBack();
            $errors[] = "Erro ao emitir nota: ".$e->getMessage();
        }
    }
}
?>

<div class="row p-5">
  <div class="col-md-8 w-100">
    <h4>Emitir Nota Fiscal</h4>

    <?php if($errors): ?>
      <div class="alert alert-danger"><?= e(implode('<br>', $errors)) ?></div>
    <?php endif; ?>
    <?php if($success): ?>
      <div class="alert alert-success"><?= e($success) ?></div>
    <?php endif; ?>

    <form method="post">
      <div class="row g-2">
        <div class="col-md-3">
          <label>Número</label>
          <input name="numero" class="form-control" required>
        </div>
        <div class="col-md-2">
          <label>Série</label>
          <input name="serie" class="form-control">
        </div>
        <div class="col-md-3">
          <label>Data emissão</label>
          <input name="data_emissao" value="<?= date('Y-m-d') ?>" class="form-control" type="date" required>
        </div>
        <div class="col-md-4">
          <label>Revendedor</label>
          <select name="revendedor_id" class="form-select" required>
            <option value="">-- selecione --</option>
            <?php foreach($revendedores as $r): ?>
              <option value="<?= $r['id'] ?>"><?= e($r['razao_social']) ?></option>
            <?php endforeach; ?>
          </select>
        </div>
      </div>

      <hr>
      <h5>Itens</h5>
      <div id="items">
        <div class="row g-2 mb-2 item-row">
          <div class="col-md-5">
            <select name="item_lote[]" class="form-select">
              <option value="">-- selecione lote --</option>
              <?php foreach($lotes as $l): ?>
                <option value="<?= $l['id'] ?>"><?= e($l['codigo_lote'].' | '.$l['picole_nome'].' | disp: '.$l['quantidade_disponivel']) ?></option>
              <?php endforeach; ?>
            </select>
          </div>
          <div class="col-md-2"><input name="item_qt[]" class="form-control" type="number" placeholder="qt"></div>
          <div class="col-md-3"><input name="item_preco[]" class="form-control" type="number" step="0.01" placeholder="preço unitário"></div>
          <div class="col-md-2"><button type="button" class="btn btn-danger remove-item">×</button></div>
        </div>
      </div>

      <button type="button" id="add-item" class="btn btn-outline-secondary btn-sm mb-3">Adicionar item</button>

      <div>
        <button class="btn btn-primary">Emitir Nota</button>
        <a class="btn btn-secondary" href="index.php">Voltar</a>
      </div>
    </form>
  </div>
</div>

<script>
document.addEventListener('click', function(e){
  if(e.target.matches('#add-item')) {
    const tpl = document.querySelector('.item-row').outerHTML;
    document.getElementById('items').insertAdjacentHTML('beforeend', tpl);
  }
  if(e.target.matches('.remove-item')) e.target.closest('.item-row').remove();
});
</script>

<?php require_once 'footer.php'; ?>
