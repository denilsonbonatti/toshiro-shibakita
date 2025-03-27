<html>
<head>
    <title>Exemplo PHP</title>
</head>
<body>

<?php
// Desativar exibição de erros em produção
ini_set("display_errors", 0);
error_reporting(E_ALL);

// Definição do cabeçalho para UTF-8
header('Content-Type: text/html; charset=UTF-8');

echo 'Versão Atual do PHP: ' . phpversion() . '<br>';

// Pegando credenciais de variáveis de ambiente
$servername = getenv('DB_HOST') ?: '54.234.153.24';
$username = getenv('DB_USER') ?: 'root';
$password = getenv('DB_PASS') ?: 'Senha123';
$database = getenv('DB_NAME') ?: 'meubanco';

// Conexão com o banco de dados usando MySQLi
$conn = new mysqli($servername, $username, $password, $database);

// Verifica a conexão
if ($conn->connect_error) {
    die("Falha na conexão: " . $conn->connect_error);
}
echo "Conectado com sucesso ao banco de dados!";

$conn->close();
?>

</body>
</html>

