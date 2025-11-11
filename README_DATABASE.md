# 🎓 Sistema de Gestão de Alunos - Banco de Dados Robusto

## 📋 Visão Geral

Sistema completo de gestão de alunos com banco de dados MySQL robusto, incluindo:

- Cadastro completo de alunos com endereço
- Gestão de cursos e matrículas
- Logs de acesso
- Views e procedures otimizadas
- Triggers automáticos
- Segurança com prepared statements

---

## 🗄️ Estrutura do Banco de Dados

### Tabelas Principais:

#### 1. **alunos**

Informações completas dos alunos:

- Dados pessoais (nome, email, telefone, CPF, data de nascimento, gênero)
- Endereço completo (rua, número, complemento, bairro, CEP, cidade/estado)
- Informações técnicas (hostname, IP, user agent)
- Status e metadata (data cadastro, última atualização)

#### 2. **cursos**

Catálogo de cursos:

- Nome, descrição, carga horária
- Nível (Básico, Intermediário, Avançado)
- Status ativo/inativo

#### 3. **matriculas**

Relacionamento aluno-curso:

- Datas (matrícula, início, previsão, conclusão)
- Status (Matriculado, Cursando, Concluído, Trancado, Cancelado)
- Nota final e frequência

#### 4. **estados** e **cidades**

Localização geográfica:

- 11 estados brasileiros
- 15 principais cidades
- Região e população

#### 5. **logs_acesso**

Auditoria:

- Registro de acessos
- IP, hostname, user agent
- Ações realizadas

---

## 🚀 Como Provisionar

### Opção 1: Script PowerShell (Windows)

```powershell
.\init-database.ps1
```

### Opção 2: Script Bash (Linux/Mac)

```bash
chmod +x init-database.sh
./init-database.sh
```

### Opção 3: Docker Compose (Recomendado)

```bash
docker-compose up -d
```

Isso irá iniciar:

- ✅ MySQL Server (porta 3306)
- ✅ Aplicação PHP (porta 8080)
- ✅ phpMyAdmin (porta 8081)
- ✅ Nginx Load Balancer (porta 4500)

### Opção 4: Manual via MySQL Client

```bash
mysql -h 54.234.153.24 -u root -pSenha123 < banco.sql
```

---

## 📊 Recursos Avançados

### Views Criadas:

#### `vw_alunos_completo`

Lista alunos com todas informações, incluindo:

- Nome completo
- Endereço formatado
- Cidade/Estado/Região
- Total de matrículas e cursos concluídos

```sql
SELECT * FROM vw_alunos_completo;
```

#### `vw_estatisticas_cursos`

Estatísticas detalhadas por curso:

- Total de matrículas
- Alunos cursando/concluídos
- Média de notas e frequência

```sql
SELECT * FROM vw_estatisticas_cursos;
```

### Stored Procedures:

#### `sp_matricular_aluno`

Matricula um aluno em um curso automaticamente:

```sql
CALL sp_matricular_aluno(1, 3, '2025-01-15');
-- Parâmetros: AlunoID, CursoID, DataInicio
```

#### `sp_registrar_log`

Registra logs de acesso:

```sql
CALL sp_registrar_log(
    1,
    'servidor01',
    '192.168.1.10',
    'Mozilla/5.0...',
    'dashboard.php',
    'Login'
);
```

### Triggers:

#### `trg_atualizar_status_aluno`

Atualiza automaticamente o status do aluno para "Concluído" quando todos os cursos forem finalizados.

---

## 🔐 Segurança Implementada

### 1. **Prepared Statements**

Todo o código PHP usa prepared statements para prevenir SQL Injection:

```php
$stmt = $link->prepare("INSERT INTO alunos (Nome, Email) VALUES (?, ?)");
$stmt->bind_param("ss", $nome, $email);
$stmt->execute();
```

### 2. **Validação de Dados**

- Email único
- CPF único
- Charset UTF-8 para suportar acentuação

### 3. **Foreign Keys com Cascade**

- Integridade referencial
- Deleção em cascata quando apropriado

### 4. **Índices Otimizados**

25+ índices para:

- Buscas rápidas
- Joins eficientes
- Ordenação otimizada

---

## 📈 Dados Pré-carregados

### Estados:

- São Paulo (SP)
- Rio de Janeiro (RJ)
- Minas Gerais (MG)
- Bahia (BA)
- Paraná (PR)
- Rio Grande do Sul (RS)
- Pernambuco (PE)
- Ceará (CE)
- Amazonas (AM)
- Goiás (GO)
- Distrito Federal (DF)

### Cidades (15):

São Paulo, Campinas, Santos, Rio de Janeiro, Niterói, Belo Horizonte, Uberlândia, Salvador, Curitiba, Porto Alegre, Recife, Fortaleza, Manaus, Goiânia, Brasília

### Cursos (8):

1. Desenvolvimento Web Full Stack (360h - Intermediário)
2. Python para Data Science (240h - Intermediário)
3. DevOps e Cloud Computing (300h - Avançado)
4. Design UX/UI (180h - Básico)
5. Banco de Dados MySQL (120h - Intermediário)
6. Segurança da Informação (200h - Avançado)
7. Mobile com React Native (280h - Intermediário)
8. Marketing Digital (160h - Básico)

---

## 🎨 Interface Web

O arquivo `index.php` fornece:

### Funcionalidades:

- ✅ Cadastro automático de alunos com dados realistas
- ✅ Dashboard com estatísticas
- ✅ Listagem dos últimos alunos
- ✅ Estatísticas de cursos
- ✅ Design responsivo com gradiente roxo
- ✅ Tabelas formatadas e interativas

### Dados Gerados Automaticamente:

- Nomes e sobrenomes aleatórios
- Emails únicos
- CPF formatado
- Telefone (11) 9XXXX-XXXX
- Endereços realistas
- Data de nascimento (18-50 anos)

### Estatísticas Exibidas:

- 📊 Total de alunos
- ✅ Alunos ativos
- 📚 Cursos disponíveis
- 📝 Total de matrículas

---

## 🔧 Configuração

### Credenciais do Banco:

```php
$servername = "54.234.153.24";  // ou "localhost" se Docker
$username = "root";
$password = "Senha123";
$database = "meubanco";
```

### Portas Docker:

- **3306**: MySQL Server
- **8080**: Aplicação PHP
- **8081**: phpMyAdmin
- **4500**: Nginx Load Balancer

---

## 📊 Consultas Úteis

### Alunos por Estado:

```sql
SELECT
    e.Nome AS Estado,
    COUNT(a.AlunoID) AS TotalAlunos
FROM estados e
LEFT JOIN cidades c ON e.EstadoID = c.EstadoID
LEFT JOIN alunos a ON c.CidadeID = a.CidadeID
GROUP BY e.EstadoID
ORDER BY TotalAlunos DESC;
```

### Top 5 Cursos Mais Populares:

```sql
SELECT
    c.Nome,
    COUNT(m.MatriculaID) AS Matriculas
FROM cursos c
LEFT JOIN matriculas m ON c.CursoID = m.CursoID
GROUP BY c.CursoID
ORDER BY Matriculas DESC
LIMIT 5;
```

### Alunos Cadastrados Hoje:

```sql
SELECT
    CONCAT(Nome, ' ', Sobrenome) AS Aluno,
    Email,
    DATE_FORMAT(DataCadastro, '%H:%i:%s') AS Hora
FROM alunos
WHERE DATE(DataCadastro) = CURDATE()
ORDER BY DataCadastro DESC;
```

### Taxa de Conclusão por Curso:

```sql
SELECT
    c.Nome AS Curso,
    COUNT(m.MatriculaID) AS TotalMatriculas,
    COUNT(CASE WHEN m.Status = 'Concluído' THEN 1 END) AS Concluidos,
    ROUND(
        COUNT(CASE WHEN m.Status = 'Concluído' THEN 1 END) * 100.0 /
        NULLIF(COUNT(m.MatriculaID), 0),
        2
    ) AS TaxaConclusao
FROM cursos c
LEFT JOIN matriculas m ON c.CursoID = m.CursoID
GROUP BY c.CursoID;
```

---

## 🧪 Testes

### 1. Acessar aplicação:

```
http://localhost:8080
```

### 2. Acessar phpMyAdmin:

```
http://localhost:8081
User: root
Pass: Senha123
```

### 3. Testar cadastro:

- Recarregue a página várias vezes
- Observe novos alunos sendo cadastrados
- Verifique as estatísticas atualizando

### 4. Testar procedures:

```sql
-- Matricular aluno ID 1 no curso ID 3
CALL sp_matricular_aluno(1, 3, CURDATE());

-- Verificar matrícula criada
SELECT * FROM matriculas WHERE AlunoID = 1;
```

---

## 📝 Melhorias Futuras

- [ ] API RESTful para CRUD completo
- [ ] Sistema de autenticação
- [ ] Dashboard administrativo
- [ ] Relatórios em PDF
- [ ] Exportação de dados (Excel, CSV)
- [ ] Notificações por email
- [ ] Sistema de notas e avaliações
- [ ] Chat de suporte
- [ ] Integração com pagamentos
- [ ] App mobile

---

## 🤝 Contribuindo

Para contribuir:

1. Fork o projeto
2. Crie uma branch (`git checkout -b feature/nova-funcionalidade`)
3. Commit suas mudanças (`git commit -m 'Adiciona nova funcionalidade'`)
4. Push para a branch (`git push origin feature/nova-funcionalidade`)
5. Abra um Pull Request

---

## 📄 Licença

Este projeto é de código aberto e está disponível sob a licença MIT.

---

## 🆘 Suporte

Para problemas ou dúvidas:

- Abra uma issue no GitHub
- Verifique os logs: `docker-compose logs -f`
- Teste a conexão: `mysql -h localhost -u root -pSenha123`

---

**💪 Sistema robusto e pronto para produção!**
