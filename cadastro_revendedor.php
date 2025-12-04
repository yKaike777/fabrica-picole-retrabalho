<?php
require_once 'header.php';

$errors = [];
$success = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $razao_social = trim($_POST['razao_social'] ?? '');
    $nome_contato = trim($_POST['nome_contato'] ?? '');
    $email = trim($_POST['email'] ?? '');
    $telefone = trim($_POST['telefone'] ?? '');
    $endereco = trim($_POST['endereco'] ?? '');
    $cidade = trim($_POST['cidade'] ?? '');
    $estado = trim($_POST['estado'] ?? '');

    if ($razao_social === '' || $nome_contato === '') {
        $errors[] = "Razão Social e Nome de Contato são obrigatórios.";
    }

    if (empty($errors)) {
        try {
            $stmt = $pdo->prepare("INSERT INTO revendedores (razao_social, nome_contato, email, telefone, endereco, cidade, estado) VALUES (?, ?, ?, ?, ?, ?, ?)");
            $stmt->execute([$razao_social, $nome_contato, $email, $telefone, $endereco, $cidade, $estado]);
            $success = "Revendedor cadastrado com sucesso.";
        } catch (Exception $e) {
            $errors[] = "Erro ao salvar: " . $e->getMessage();
        }
    }
}
?>

<div class="row p-5">
    <div class="col-md-8 w-100">
        <h4>Cadastrar Revendedor</h4>

        <?php if ($errors): ?>
            <div class="alert alert-danger">
                <?php foreach ($errors as $err) echo "<div>" . e($err) . "</div>"; ?>
            </div>
        <?php endif; ?>
        <?php if ($success): ?>
            <div class="alert alert-success"><?= e($success) ?></div>
        <?php endif; ?>

        <form method="post">
            <div class="mb-3">
                <label class="form-label">Razão Social</label>
                <input name="razao_social" class="form-control" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Nome de Contato</label>
                <input name="nome_contato" class="form-control" required>
            </div>

            <div class="row">
                <div class="col-md-6 mb-3">
                    <label class="form-label">Email</label>
                    <input name="email" type="email" class="form-control">
                </div>
                <div class="col-md-6 mb-3">
                    <label class="form-label">Telefone</label>
                    <input name="telefone" class="form-control">
                </div>
            </div>

            <div class="mb-3">
                <label class="form-label">Endereço</label>
                <input name="endereco" class="form-control">
            </div>

            <div class="row">
                <div class="col-md-8 mb-3">
                    <label class="form-label">Cidade</label>
                    <input name="cidade" class="form-control">
                </div>
                <div class="col-md-4 mb-3">
                    <label class="form-label">Estado</label>
                    <select name="estado" class="form-select">
                        <option value="">-- UF --</option>
                        <option value="AC">AC</option>
                        <option value="AL">AL</option>
                        <option value="AP">AP</option>
                        <option value="AM">AM</option>
                        <option value="BA">BA</option>
                        <option value="CE">CE</option>
                        <option value="DF">DF</option>
                        <option value="ES">ES</option>
                        <option value="GO">GO</option>
                        <option value="MA">MA</option>
                        <option value="MT">MT</option>
                        <option value="MS">MS</option>
                        <option value="MG">MG</option>
                        <option value="PA">PA</option>
                        <option value="PB">PB</option>
                        <option value="PR">PR</option>
                        <option value="PE">PE</option>
                        <option value="PI">PI</option>
                        <option value="RJ">RJ</option>
                        <option value="RN">RN</option>
                        <option value="RS">RS</option>
                        <option value="RO">RO</option>
                        <option value="RR">RR</option>
                        <option value="SC">SC</option>
                        <option value="SP">SP</option>
                        <option value="SE">SE</option>
                        <option value="TO">TO</option>
                    </select>
                </div>
            </div>

            <div class="mt-3">
                <button class="btn btn-primary">Salvar Revendedor</button>
                <a class="btn btn-secondary" href="index.php">Cancelar</a>
            </div>
        </form>
    </div>
</div>

<?php require_once 'footer.php'; ?>
