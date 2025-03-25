
<!DOCTYPE html>
<html lang="pt">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Exemplo PHP</title>
</head>
<body>

<?php
// Ativar relatórios de erro para depuração
mysqli_report(MYSQLI_REPORT_ERROR | MYSQLI_REPORT_STRICT);

// Definir credenciais do banco (melhor usar variáveis de ambiente em produção)
$servername = "54.234.153.24";
$username = "root";
$password = "Senha123";
$database = "meubanco";

// Exibir a versão do PHP
echo "<h3>Versão Atual do PHP: " . phpversion() . "</h3>";

try {
    // Criar conexão
    $link = new mysqli($servername, $username, $password, $database);
    
    // Definir charset para evitar problemas com acentuação
    $link->set_charset("utf8");

    echo "<p>Conexão bem-sucedida!</p>";
} catch (Exception $e) {
    echo "<p style='color: red;'>Erro na conexão: " . $e->getMessage() . "</p>";
}

// Fechar conexão após uso
$link->close();
?>

</body>
</html>
