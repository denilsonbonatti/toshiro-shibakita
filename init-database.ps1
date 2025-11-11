# =========================================
# SCRIPT DE INICIALIZAÇÃO DO BANCO DE DADOS (PowerShell)
# =========================================

Write-Host "🚀 Iniciando provisionamento do banco de dados..." -ForegroundColor Cyan

# Variáveis de configuração
$DB_HOST = "54.234.153.24"
$DB_USER = "root"
$DB_PASS = "Senha123"
$DB_NAME = "meubanco"

# Verificar se o MySQL Client está instalado
Write-Host "📡 Verificando instalação do MySQL Client..." -ForegroundColor Yellow

$mysqlPath = Get-Command mysql -ErrorAction SilentlyContinue

if (-not $mysqlPath) {
    Write-Host "✗ MySQL Client não encontrado!" -ForegroundColor Red
    Write-Host "Instale o MySQL Client ou use o script via Docker" -ForegroundColor Yellow
    exit 1
}

Write-Host "✓ MySQL Client encontrado: $($mysqlPath.Source)" -ForegroundColor Green

# Testar conexão
Write-Host "📡 Testando conexão com o servidor MySQL..." -ForegroundColor Yellow

$testConnection = "SELECT 1" | mysql -h $DB_HOST -u $DB_USER -p$DB_PASS 2>&1

if ($LASTEXITCODE -eq 0) {
    Write-Host "✓ Conexão estabelecida com sucesso!" -ForegroundColor Green
} else {
    Write-Host "✗ Erro ao conectar ao MySQL" -ForegroundColor Red
    Write-Host $testConnection -ForegroundColor Red
    exit 1
}

# Executar script SQL
Write-Host "📝 Executando script banco.sql..." -ForegroundColor Yellow

Get-Content "banco.sql" | mysql -h $DB_HOST -u $DB_USER -p$DB_PASS 2>&1

if ($LASTEXITCODE -eq 0) {
    Write-Host "✓ Script SQL executado com sucesso!" -ForegroundColor Green
} else {
    Write-Host "✗ Erro ao executar script SQL" -ForegroundColor Red
    exit 1
}

# Verificar tabelas criadas
Write-Host "🔍 Verificando estrutura do banco..." -ForegroundColor Yellow

$query = @"
SELECT 
    TABLE_NAME,
    TABLE_ROWS,
    ROUND((DATA_LENGTH + INDEX_LENGTH) / 1024, 2) AS Size_KB
FROM information_schema.TABLES
WHERE TABLE_SCHEMA = '$DB_NAME'
ORDER BY TABLE_NAME;
"@

Write-Host "Tabelas criadas:" -ForegroundColor Green
$query | mysql -h $DB_HOST -u $DB_USER -p$DB_PASS -t

# Estatísticas
Write-Host ""
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Green
Write-Host "✓ Provisionamento concluído com sucesso!" -ForegroundColor Green
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Green
Write-Host ""

$statsQuery = @"
SELECT 
    'Estados' as Tabela, COUNT(*) as Total FROM estados
UNION ALL
SELECT 'Cidades', COUNT(*) FROM cidades
UNION ALL
SELECT 'Cursos', COUNT(*) FROM cursos
UNION ALL
SELECT 'Alunos', COUNT(*) FROM alunos
UNION ALL
SELECT 'Matriculas', COUNT(*) FROM matriculas;
"@

Write-Host "📊 Estatísticas:" -ForegroundColor Cyan
$statsQuery | mysql -h $DB_HOST -u $DB_USER -p$DB_PASS -D $DB_NAME -t

Write-Host ""
Write-Host "💡 Próximos passos:" -ForegroundColor Yellow
Write-Host "   1. Acesse o sistema via navegador" -ForegroundColor White
Write-Host "   2. O index.php irá cadastrar alunos automaticamente" -ForegroundColor White
Write-Host "   3. Use as views e procedures criadas para análises" -ForegroundColor White
Write-Host ""
