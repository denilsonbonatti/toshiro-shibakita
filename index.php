<?php
declare(strict_types=1);

ini_set('display_errors', '1');
error_reporting(E_ALL);

$servername = "db";
$username   = "root";
$password   = "Senha123";
$database   = "meubanco";

function conectarBanco($host, $user, $pass, $db) {
    mysqli_report(MYSQLI_REPORT_ERROR | MYSQLI_REPORT_STRICT);
    return new mysqli($host, $user, $pass, $db);
}

function inserirRegistro($conn) {
    $valor = strtoupper(bin2hex(random_bytes(4)));
    $host  = gethostname();

    $stmt = $conn->prepare("
        INSERT INTO dados
        (Nome, Sobrenome, Endereco, Cidade, Host)
        VALUES (?, ?, ?, ?, ?)
    ");

    $stmt->bind_param("sssss", $valor, $valor, $valor, $valor, $host);
    $stmt->execute();
    $stmt->close();

    return $host;
}

try {
    $conn = conectarBanco($servername, $username, $password, $database);
    $hostContainer = inserirRegistro($conn);
    $conn->close();
    $sucesso = true;

} catch (Exception $e) {
    $erro = $e->getMessage();
    $sucesso = false;
}
?>

<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <title>Projeto Docker PHP</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            text-align: center;
            margin-top: 100px;
        }
        .box {
            background: white;
            padding: 30px;
            margin: auto;
            width: 400px;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        .success { color: green; }
        .error { color: red; }
    </style>
</head>
<body>

<div class="box">
    <h2>Projeto Docker - Microsserviços</h2>

    <?php if ($sucesso): ?>
        <p class="success">✅ Registro inserido com sucesso!</p>
        <p><strong>Container:</strong> <?= htmlspecialchars($hostContainer) ?></p>
    <?php else: ?>
        <p class="error">❌ Erro: <?= htmlspecialchars($erro) ?></p>
    <?php endif; ?>

</div>

</body>
</html>