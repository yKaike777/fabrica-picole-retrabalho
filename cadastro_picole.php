<?php
require_once 'header.php';

$sabores = $pdo->query("SELECT id,nome FROM sabores ORDER BY nome")->fetchAll();
$embalagens = $pdo->query("SELECT id,nome FROM tipos_embalagem ORDER BY nome")->fetchAll();
$ingredientes = $pdo->query("SELECT id,nome,unidade_medida FROM ingredientes ORDER BY nome")->fetchAll();
$aditivos = $pdo->query("SELECT id,nome FROM aditivos_nutritivos ORDER BY nome")->fetchAll();
$conservantes = $pdo->query("SELECT id,nome FROM conservantes ORDER BY nome")->fetchAll();

$errors = [];
$success = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $codigo = trim($_POST['codigo'] ?? '');
    $nome = trim($_POST['nome'] ?? '');
    $tipo = $_POST['tipo'] ?? 'normal';
    $sabor_id = $_POST['sabor_id'] ?? null;
    $embalagem_id = $_POST['tipo_embalagem_id'] ?: null;
    $peso_g = $_POST['peso_g'] ?: null;
    $preco = $_POST['preco_venda'] ?: 0;
    $descricao = $_POST['descricao'] ?: '';

    if ($codigo === '' || $nome === '' || !$sabor_id) $errors[] = "Código, Nome e Sabor são obrigatórios.";

    if (empty($errors)) {
        try {
            $pdo->beginTransaction();
            $ins = $pdo->prepare("INSERT INTO picoles (codigo,nome,tipo,sabor_id,tipo_embalagem_id,peso_g,preco_venda,descricao) VALUES (?,?,?,?,?,?,?,?)");
            $ins->execute([$codigo,$nome,$tipo,$sabor_id,$embalagem_id,$peso_g,$preco,$descricao]);
            $picole_id = $pdo->lastInsertId();

            if (!empty($_POST['ingrediente_id'])) {
                foreach($_POST['ingrediente_id'] as $idx => $ing_id){
                    $q = $_POST['ingred_quant'][$idx] ?? 0;
                    if ($ing_id && floatval($q) > 0) {
                        $pdo->prepare("INSERT INTO picole_ingredientes (picole_id,ingrediente_id,quantidade,unidade) VALUES (?,?,?,?)")
                            ->execute([$picole_id, $ing_id, $q, $_POST['ingred_unidade'][$idx] ?? 'g']);
                    }
                }
            }

            if (!empty($_POST['aditivo_id'])) {
                foreach($_POST['aditivo_id'] as $idx => $ad) {
                    if ($ad) {
                        $dos = $_POST['ad_dosagem'][$idx] ?? null;
                        $pdo->prepare("INSERT INTO picole_aditivos (picole_id,aditivo_id,dosagem) VALUES (?,?,?)")
                            ->execute([$picole_id,$ad,$dos]);
                    }
                }
            }

            if (!empty($_POST['conservante_id'])) {
                foreach($_POST['conservante_id'] as $idx => $c) {
                    if ($c) {
                        $dos = $_POST['cons_dosagem'][$idx] ?? null;
                        $pdo->prepare("INSERT INTO picole_conservantes (picole_id,conservante_id,dosagem) VALUES (?,?,?)")
                            ->execute([$picole_id,$c,$dos]);
                    }
                }
            }

            $pdo->commit();
            $success = "Picolé cadastrado com sucesso.";
        } catch (Exception $e){
            $pdo->rollBack();
            $errors[] = "Erro ao salvar: " . $e->getMessage();
        }
    }
}

?>

<div class="row p-5">
  <div class="col-md-8 w-100">
    <h4>Cadastrar Picolé</h4>

    <?php if($errors): ?>
      <div class="alert alert-danger">
        <?php foreach($errors as $err) echo "<div>".e($err)."</div>"; ?>
      </div>
    <?php endif; ?>
    <?php if($success): ?>
      <div class="alert alert-success"><?= e($success) ?></div>
    <?php endif; ?>

    <form method="post">
      <div class="mb-3">
        <label class="form-label">Código</label>
        <input name="codigo" class="form-control" required>
      </div>

      <div class="mb-3">
        <label class="form-label">Nome</label>
        <input name="nome" class="form-control" required>
      </div>

      <div class="mb-3">
        <label class="form-label">Tipo</label>
        <select name="tipo" id="tipo" class="form-select">
          <option value="normal">Normal</option>
          <option value="ao_leite">Ao Leite</option>
        </select>
      </div>

      <div class="mb-3">
        <label class="form-label">Sabor</label>
        <select name="sabor_id" class="form-select" required>
          <option value="">-- selecione --</option>
          <?php foreach($sabores as $s): ?>
            <option value="<?= $s['id'] ?>"><?= e($s['nome']) ?></option>
          <?php endforeach; ?>
        </select>
      </div>

      <div class="row">
        <div class="col-md-6 mb-3">
          <label class="form-label">Tipo Embalagem</label>
          <select name="tipo_embalagem_id" class="form-select">
            <option value="">-- selecione --</option>
            <?php foreach($embalagens as $t): ?>
              <option value="<?= $t['id'] ?>"><?= e($t['nome']) ?></option>
            <?php endforeach; ?>
          </select>
        </div>
        <div class="col-md-3 mb-3">
          <label class="form-label">Peso (g)</label>
          <input name="peso_g" class="form-control" type="number" step="0.01">
        </div>
        <div class="col-md-3 mb-3">
          <label class="form-label">Preço (R$)</label>
          <input name="preco_venda" class="form-control" type="number" step="0.01" value="0.00">
        </div>
      </div>

      <div class="mb-3">
        <label class="form-label">Descrição</label>
        <textarea name="descricao" class="form-control"></textarea>
      </div>

      <hr>
      <h5>Ingredientes</h5>
      <div id="ingredientes-list">
        <div class="row g-2 mb-2 ing-row">
          <div class="col-md-6">
            <select name="ingrediente_id[]" class="form-select">
              <option value="">-- selecione ingrediente --</option>
              <?php foreach($ingredientes as $ing): ?>
                <option value="<?= $ing['id'] ?>"><?= e($ing['nome']) ?> (<?= e($ing['unidade_medida']) ?>)</option>
              <?php endforeach; ?>
            </select>
          </div>
          <div class="col-md-3"><input name="ingred_quant[]" class="form-control" placeholder="quantidade"></div>
          <div class="col-md-2"><input name="ingred_unidade[]" class="form-control" placeholder="unidade"></div>
          <div class="col-md-1"><button type="button" class="btn btn-danger btn-sm remove-ing">×</button></div>
        </div>
      </div>
      <button type="button" id="add-ingred" class="btn btn-outline-secondary btn-sm mb-3">Adicionar ingrediente</button>

      <hr>
      <h5 id="aditivos-title"><i class="fa-solid fa-info-circle" id="aditivos-info-icon"></i> Aditivos</h5>
      <div id="aditivos-list">
        <div class="row g-2 mb-2 ad-row">
          <div class="col-md-6">
            <select name="aditivo_id[]" class="form-select aditivo-input">
              <option value="">-- selecione aditivo --</option>
              <?php foreach($aditivos as $a): ?>
                <option value="<?= $a['id'] ?>"><?= e($a['nome']) ?></option>
              <?php endforeach; ?>
            </select>
          </div>
          <div class="col-md-5"><input name="ad_dosagem[]" class="form-control ad-dosagem-input" placeholder="dosagem (ex: 0.5%)"></div>
          <div class="col-md-1"><button type="button" class="btn btn-danger btn-sm remove-ad">×</button></div>
        </div>

        <div id="aditivo-info" class="alert-info">
          <span><div class="listra"></div>Aditivos só estão disponíveis para picolés ao leite.</span>
        </div>
      </div>
      <button type="button" id="add-ad" class="btn btn-outline-secondary btn-sm mb-3">Adicionar aditivo</button>

      <hr>
      <h5 id="conservantes-title"><i class="fa-solid fa-info-circle" id="conservantes-info-icon"></i> Conservantes</h5>
      <div id="cons-list">
        <div class="row g-2 mb-2 cons-row">
          <div class="col-md-6">
            <select name="conservante_id[]" class="form-select conservante-input">
              <option value="">-- selecione conservante --</option>
              <?php foreach($conservantes as $c): ?>
                <option value="<?= $c['id'] ?>"><?= e($c['nome']) ?></option>
              <?php endforeach; ?>
            </select>
          </div>
          <div class="col-md-5"><input name="cons_dosagem[]" class="form-control cons-dosagem-input" placeholder="dosagem"></div>
          <div class="col-md-1"><button type="button" class="btn btn-danger btn-sm remove-cons">×</button></div>
        </div>

        <div id="conservante-info" class="alert-info">
          <span><div class="listra"></div>Conservantes só estão disponíveis para picolés ao leite.</span>
        </div>
      </div>
      <button type="button" id="add-cons" class="btn btn-outline-secondary btn-sm mb-3">Adicionar conservante</button>

      <div class="mt-3">
        <button class="btn btn-primary">Salvar Picolé</button>
        <a class="btn btn-secondary" href="index.php">Cancelar</a>
      </div>
    </form>
  </div>
</div>

<script>
document.addEventListener('click', function(e){
  if(e.target.matches('#add-ingred')) {
    const tpl = document.querySelector('.ing-row').outerHTML;
    document.getElementById('ingredientes-list').insertAdjacentHTML('beforeend', tpl);
  }
  if(e.target.matches('#add-ad')) {
    const tpl = document.querySelector('.ad-row').outerHTML;
    document.getElementById('aditivos-list').insertAdjacentHTML('beforeend', tpl);
    toggleAditivosConservantes(); // Re-apply state to new row
  }
  if(e.target.matches('#add-cons')) {
    const tpl = document.querySelector('.cons-row').outerHTML;
    document.getElementById('cons-list').insertAdjacentHTML('beforeend', tpl);
    toggleAditivosConservantes(); // Re-apply state to new row
  }
  if(e.target.matches('.remove-ing')) e.target.closest('.ing-row').remove();
  if(e.target.matches('.remove-ad')) e.target.closest('.ad-row').remove();
  if(e.target.matches('.remove-cons')) e.target.closest('.cons-row').remove();
});

const tipo = document.getElementById('tipo');

function toggleAditivosConservantes() {
  const isNormal = tipo.value === "normal";
  document.querySelectorAll('.aditivo-input').forEach(el => el.disabled = isNormal);
  document.querySelectorAll('.conservante-input').forEach(el => el.disabled = isNormal);

  document.querySelectorAll('.ad-dosagem-input').forEach(el => el.disabled = isNormal);
  document.querySelectorAll('.cons-dosagem-input').forEach(el => el.disabled = isNormal);

  document.querySelectorAll('#add-ad').forEach(el => el.disabled = isNormal);
  document.querySelectorAll('#add-cons').forEach(el => el.disabled = isNormal);

  document.getElementById('aditivos-title').style.color = isNormal ? 'grey' : 'black';
  document.getElementById('conservantes-title').style.color = isNormal ? 'grey' : 'black';
}

tipo.addEventListener('change', toggleAditivosConservantes);

toggleAditivosConservantes();

const aditivoIcon = document.getElementById("aditivos-info-icon");
const conservanteIcon = document.getElementById("conservantes-info-icon");

function toggleDisplay(elementId) {
    const el = document.getElementById(elementId);
    if (el.style.display === 'none' || el.style.display === '') {
        el.style.display = 'block';
    } else {
        el.style.display = 'none';
    }
}

aditivoIcon.addEventListener('mouseover', function(e){
  toggleDisplay('aditivo-info');
});

aditivoIcon.addEventListener('mouseout', function(e){
  toggleDisplay('aditivo-info');
});

conservanteIcon.addEventListener('mouseover', function(e){
  toggleDisplay('conservante-info');
});

conservanteIcon.addEventListener('mouseout', function(e){
  toggleDisplay('conservante-info');
});
</script>

<style>

  #aditivos-list, #cons-list{
    position: relative;
  }

  .fa-info-circle{
    cursor: pointer;
    user-select: none;
  }

  .alert-info{
    display: none;
    position: absolute;
    top: -150%;
    left: 0;
    width: 100%;
    height: 50px;
    padding: 10px;
    background-color: #f8f9fa;
    border: 1px solid #dee2e6;
    border-radius: 4px;
    z-index: 1000;
    box-shadow: 2px 2px 5px rgba(0, 0, 0, 0.4);
  }

  .listra{
    position: absolute;
    left: 0;
    top: 0;
    height: 100%;
    width: 5px;
    border-top-left-radius: 4px;
    border-bottom-left-radius: 4px;
    background-color: #ff0000ff;
  }
</style>

<?php require_once 'footer.php'; ?>
