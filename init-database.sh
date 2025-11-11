#!/bin/bash

# =========================================
# SCRIPT DE INICIALIZAÇÃO DO BANCO DE DADOS
# =========================================

echo "🚀 Iniciando provisionamento do banco de dados..."

# Variáveis de configuração
DB_HOST="54.234.153.24"
DB_USER="root"
DB_PASS="Senha123"
DB_NAME="meubanco"

# Cores para output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Verificar se o MySQL está acessível
echo -e "${YELLOW}📡 Verificando conexão com o MySQL...${NC}"
if mysql -h $DB_HOST -u $DB_USER -p$DB_PASS -e "SELECT 1" > /dev/null 2>&1; then
    echo -e "${GREEN}✓ Conexão estabelecida com sucesso!${NC}"
else
    echo -e "${RED}✗ Erro ao conectar ao MySQL. Verifique as credenciais.${NC}"
    exit 1
fi

# Executar script SQL
echo -e "${YELLOW}📝 Executando script banco.sql...${NC}"
if mysql -h $DB_HOST -u $DB_USER -p$DB_PASS < banco.sql; then
    echo -e "${GREEN}✓ Banco de dados criado com sucesso!${NC}"
else
    echo -e "${RED}✗ Erro ao executar script SQL.${NC}"
    exit 1
fi

# Verificar estrutura criada
echo -e "${YELLOW}🔍 Verificando estrutura do banco...${NC}"
TABLES=$(mysql -h $DB_HOST -u $DB_USER -p$DB_PASS -D $DB_NAME -e "SHOW TABLES" -s)

echo -e "${GREEN}Tabelas criadas:${NC}"
echo "$TABLES" | while read table; do
    COUNT=$(mysql -h $DB_HOST -u $DB_USER -p$DB_PASS -D $DB_NAME -e "SELECT COUNT(*) FROM $table" -s)
    echo -e "  ✓ $table (${COUNT} registros)"
done

# Resumo
echo ""
echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${GREEN}✓ Provisionamento concluído com sucesso!${NC}"
echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""
echo -e "📊 Estatísticas:"
mysql -h $DB_HOST -u $DB_USER -p$DB_PASS -D $DB_NAME << EOF
SELECT 
    'Estados' as Tabela, COUNT(*) as Total FROM estados
UNION ALL
SELECT 'Cidades', COUNT(*) FROM cidades
UNION ALL
SELECT 'Cursos', COUNT(*) FROM cursos
UNION ALL
SELECT 'Alunos', COUNT(*) FROM alunos
UNION ALL
SELECT 'Matrículas', COUNT(*) FROM matriculas;
EOF

echo ""
echo -e "${YELLOW}💡 Próximos passos:${NC}"
echo "   1. Acesse o sistema via navegador"
echo "   2. O index.php irá cadastrar alunos automaticamente"
echo "   3. Use as views e procedures criadas para análises"
echo ""
