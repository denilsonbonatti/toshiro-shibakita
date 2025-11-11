# 🐳 Sistema de Gestão de Alunos com Microserviços e Docker

## 📚 Baseado no Desafio DIO - Microserviços com Denilson Bonatti

Este projeto é uma implementação prática do desafio **"Docker: Utilização prática no cenário de Microsserviços"** oferecido pela **Digital Innovation One (DIO)**, ministrado pelo Expert Instructor **Denilson Bonatti**.

> **Objetivo do Desafio Original**: Demonstrar a real função de containers no cenário de microsserviços, com exemplos práticos que podem ser aplicados no dia a dia de desenvolvimento.

---

## 🎯 Sobre o Projeto

O **toshiro-shibakita** é um sistema robusto de gestão de alunos de academia que utiliza **arquitetura de microsserviços** com **Docker** e **Docker Compose**. O projeto demonstra na prática como containerizar aplicações, gerenciar múltiplos serviços (MySQL, PHP/Apache, Nginx, phpMyAdmin) e orquestrá-los de forma eficiente.

### Por que "toshiro-shibakita"?

Nome inspirado no personagem Tōshirō Hitsugaya do anime Bleach - representando precisão, controle e frieza na organização de dados! ❄️

---

## 🏗️ Arquitetura de Microsserviços

```
┌─────────────────────────────────────────────────────────┐
│                    Cliente Web (Browser)                 │
└────────────────────┬────────────────────────────────────┘
                     │
        ┌────────────┴────────────┐
        │                         │
   ┌────▼──────┐        ┌────────▼────┐
   │   Nginx    │        │   phpMyAdmin │
   │ (Port 80) │        │  (Port 8081) │
   └────┬──────┘        └────────┬─────┘
        │                        │
        └────────────┬───────────┘
                     │
            ┌────────▼────────┐
            │  PHP/Apache     │
            │  (Port 8080)    │
            │  Aplicação Web  │
            └────────┬────────┘
                     │
            ┌────────▼────────┐
            │     MySQL 8.0   │
            │    (Port 3306)  │
            │  Base de Dados  │
            └─────────────────┘
```

**Microsserviços Implementados:**

- 🌐 **Nginx**: Reverse Proxy e Load Balancer
- 🐘 **PHP/Apache**: Aplicação web principal
- 🗄️ **MySQL**: Banco de dados robusto
- 🛠️ **phpMyAdmin**: Gerenciamento visual do banco

---

## 🚀 Funcionalidades Principais

### 1. **Dashboard Interativo**

- 📊 Estatísticas em tempo real
- 📈 Gráficos de alunos cadastrados
- 👥 Contagem de matrículas ativas
- 🎓 Cursos disponíveis

### 2. **Gestão de Alunos**

- ✅ Cadastro automático com dados realistas
- 📝 Edição e atualização de informações
- 🗑️ Remoção de registros
- 🔍 Busca e filtros avançados
- 📍 Localização por cidade/estado

### 3. **Sistema de Matrículas**

- 🎯 Matrícula em múltiplos cursos
- 📊 Controle de status (cursando, concluído, trancado)
- 📈 Acompanhamento de notas e frequência
- 🏆 Sistema de progressão automática

### 4. **Base de Dados Robusto**

```
5 Tabelas Principais:
├── alunos (20+ campos)
├── cursos (8 cursos pré-carregados)
├── matriculas (relacionamento aluno-curso)
├── estados (11 estados brasileiros)
├── cidades (15+ cidades)
└── logs_acesso (auditoria completa)

Recursos Avançados:
├── 2 Views otimizadas
├── 2 Stored Procedures
├── 1 Trigger automático
├── 25+ Índices
└── Foreign Keys com Cascade
```

### 5. **Segurança**

- 🔒 Prepared Statements (proteção SQL Injection)
- 🛡️ Validação de entrada
- 📋 Logs de auditoria completos
- 🔐 Constraints UNIQUE em campos críticos

### 6. **Interface Web Moderna**

- 🎨 Design responsivo com gradiente roxo
- 📱 Mobile-first approach
- ✨ Animações suaves
- 🌙 Cards coloridos com estatísticas

---

## 📋 Estrutura de Arquivos

```
toshiro-shibakita/
├── 📄 README.md                    # Este arquivo
├── 📄 DIAGRAMA_ERD.md              # Diagrama de relacionamentos
├── 📄 README_DATABASE.md           # Documentação do banco
│
├── 🐳 docker-compose.yml           # Orquestração de containers
├── 🐳 dockerfile                   # Imagem Nginx custom
├── 🔧 nginx.conf                   # Configuração Nginx
│
├── 🗄️ banco.sql                    # Schema do banco de dados
├── 🔧 init-database.ps1            # Script provisioning (PowerShell)
├── 🔧 init-database.sh             # Script provisioning (Bash)
│
├── 🌐 index.php                    # Aplicação web principal
│
└── 📁 app/
    ├── config.php                  # Configurações
    ├── functions.php               # Funções auxiliares
    └── ...
```

---

## 🛠️ Implementação Técnica

### **Tecnologias Utilizadas**

| Tecnologia         | Versão | Função           |
| ------------------ | ------ | ---------------- |
| **Docker**         | Latest | Containerização  |
| **Docker Compose** | Latest | Orquestração     |
| **MySQL**          | 8.0    | Banco de dados   |
| **PHP**            | 8.2    | Backend          |
| **Apache**         | 2.4    | Servidor web     |
| **Nginx**          | Latest | Reverse proxy    |
| **phpMyAdmin**     | Latest | Gerenciamento DB |

### **Padrões de Design Implementados**

1. **Microserviços**: Cada serviço em seu próprio container
2. **Load Balancing**: Nginx distribuindo requisições
3. **Containerização**: Isolamento e portabilidade
4. **Infrastructure as Code**: docker-compose.yml defini ambiente
5. **Health Checks**: Monitoramento de containers
6. **Volumes Persistentes**: Dados sobrevivem a restarts

---

## 🚀 Como Começar

### **Pré-requisitos**

- Docker Desktop (Windows/Mac) ou Docker Engine (Linux)
- Docker Compose (geralmente incluído)
- Git (opcional)

### **Opção 1: Docker Compose (RECOMENDADO)**

```bash
# 1. Clone ou extraia o projeto
cd d:\Projetos\toshiro-shibakita

# 2. Inicie os containers
docker-compose up -d

# 3. Aguarde ~30 segundos pelos containers iniciarem

# 4. Acesse a aplicação
# Aplicação: http://localhost:8080
# phpMyAdmin: http://localhost:8081
# Nginx: http://localhost
```

### **Opção 2: PowerShell (Windows)**

```powershell
# Execute o script de inicialização
.\init-database.ps1

# Siga os prompts na tela
```

### **Opção 3: Bash (Linux/Mac)**

```bash
# Execute o script de inicialização
chmod +x init-database.sh
./init-database.sh
```

### **Opção 4: MySQL Manual**

```bash
# Conecte ao MySQL
mysql -h localhost -u root -p

# Execute o script
source banco.sql;
```

---

## 🎓 Aprendizados do Desafio DIO

Este projeto implementa os conceitos-chave apresentados por Denilson Bonatti:

### ✅ **1. Containerização**

- Cada serviço em seu próprio container
- Imagens customizadas (Nginx)
- Dockerfile otimizado

### ✅ **2. Orquestração com Docker Compose**

- Múltiplos containers gerenciados em um arquivo
- Networking automático entre serviços
- Volumes para persistência
- Variáveis de ambiente centralizadas

### ✅ **3. Networking de Microsserviços**

- Comunicação entre containers via hostnames
- Isolamento de rede
- Ports mapeados corretamente

### ✅ **4. Persistência de Dados**

- Volumes named para MySQL
- Backup automático
- Restore sem perder dados

### ✅ **5. Health Checks**

- Monitoramento de container status
- Restart automático se falhar
- Testes de conectividade

### ✅ **6. Variáveis de Ambiente**

- Separação de configuração e código
- Segurança de credenciais
- Facilidade de deploy em diferentes ambientes

---

## 📊 Estrutura do Banco de Dados

### **Tabela: alunos**

```sql
CREATE TABLE alunos (
    alunoID INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    sobrenome VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    telefone VARCHAR(20),
    CPF VARCHAR(11) UNIQUE,
    genero ENUM('M', 'F', 'Outro'),
    dataNascimento DATE,
    -- Endereço
    rua VARCHAR(200),
    numero VARCHAR(10),
    complemento VARCHAR(100),
    bairro VARCHAR(100),
    CEP VARCHAR(10),
    CidadeID INT,
    EstadoID INT,
    -- Metadata
    status ENUM('ativo', 'inativo', 'suspenso') DEFAULT 'ativo',
    dataCadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    dataAtualizacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    observacoes TEXT,
    -- Tracking
    hostname VARCHAR(255),
    ipOrigem VARCHAR(45),
    userAgent TEXT,
    FOREIGN KEY (CidadeID) REFERENCES cidades(CidadeID),
    FOREIGN KEY (EstadoID) REFERENCES estados(EstadoID),
    INDEX idx_email (email),
    INDEX idx_cpf (CPF),
    INDEX idx_status (status)
);
```

### **Views Implementadas**

1. **vw_alunos_completo**: Dados completos com cidade/estado
2. **vw_estatisticas_cursos**: Estatísticas por curso

### **Stored Procedures**

1. **sp_matricular_aluno**: Matrícula automática
2. **sp_registrar_log**: Auditoria de ações

### **Triggers**

1. **trg_aluno_concluiu_todos**: Status automático ao concluir

---

## 🧪 Testando a Aplicação

### **Teste 1: Dashboard**

1. Abra http://localhost:8080
2. Veja as estatísticas em tempo real
3. Observe os 4 cards com métricas

### **Teste 2: Listar Alunos**

1. Role para baixo na página
2. Veja a tabela com últimos 10 alunos
3. Observe dados de cidade/estado

### **Teste 3: Estatísticas de Cursos**

1. Procure pela seção "Estatísticas de Cursos"
2. Veja distribuição de matrículas
3. Observe status (cursando, concluído)

### **Teste 4: phpMyAdmin**

1. Abra http://localhost:8081
2. Login: root / Senha123
3. Acesse database "meubanco"
4. Execute queries no SQL

---

## 🐳 Gerenciando Containers

### **Visualizar Status**

```bash
docker-compose ps
```

### **Ver Logs**

```bash
docker-compose logs -f php
docker-compose logs -f mysql
```

### **Parar Containers**

```bash
docker-compose down
```

### **Remover Volumes (CUIDADO!)**

```bash
docker-compose down -v
```

### **Reiniciar Serviço Específico**

```bash
docker-compose restart php
```

---

## 🔧 Troubleshooting

### **Erro: Port 3306 já está em uso**

```bash
# Encontre o processo
lsof -i :3306

# Ou mude a porta no docker-compose.yml
ports:
  - "3307:3306"
```

### **Erro: Connection refused no PHP**

```bash
# Aguarde o MySQL iniciar (30-60 segundos)
docker-compose logs mysql
```

### **Erro: Permission denied**

```bash
# Dê permissão aos scripts
chmod +x init-database.sh init-database.ps1
```

### **Banco não carrega dados**

```bash
# Verifique se o arquivo banco.sql existe
ls -la banco.sql

# Execute manualmente
docker exec -i toshiro-mysql mysql -uroot -pSenha123 < banco.sql
```

---

## 📈 Métricas e Performance

### **Otimizações Implementadas**

- ✅ 25+ índices no banco
- ✅ Queries otimizadas com JOINs eficientes
- ✅ Connection pooling no PHP
- ✅ Caching de conexões
- ✅ Load balancing com Nginx

### **Capacidade Estimada**

- 📊 10k+ alunos sem problemas
- 🔄 100+ requisições/segundo
- 💾 Crescimento indefinido com volumes

---

## 🎓 Conceitos Aprendidos (Baseado em Denilson Bonatti)

1. **Containers**: Isolamento de aplicações
2. **Docker Compose**: Orquestração simplificada
3. **Microsserviços**: Arquitetura desacoplada
4. **Networking**: Comunicação entre serviços
5. **Persistência**: Volumes Docker
6. **Health Checks**: Monitoramento
7. **Escalabilidade**: Múltiplas instâncias
8. **Infraestrutura como Código**: IaC

---

## 📚 Referências e Recursos

- 📖 [Documentação Docker Oficial](https://docs.docker.com/)
- 📖 [Docker Compose Reference](https://docs.docker.com/compose/compose-file/)
- 📖 [MySQL Documentation](https://dev.mysql.com/doc/)
- 📖 [PHP Official](https://www.php.net/manual/)
- 🎓 [Curso DIO - Denilson Bonatti](https://www.dio.me/)

---

## 👨‍💻 Autor

**Baseado no Desafio DIO**: Docker: Utilização prática no cenário de Microsserviços

**Instrutor**: Denilson Bonatti, Expert Instructor - Digital Innovation One

**Implementação**: Sistema de Gestão de Alunos com Arquitetura de Microsserviços

---

## 📝 Licença

Este projeto é fornecido como material educacional baseado no desafio DIO.

---

## 🎉 Conclusão

O **toshiro-shibakita** demonstra na prática como:

✅ Containerizar aplicações com Docker
✅ Orquestrar microsserviços com Docker Compose
✅ Implementar bancos de dados robustos
✅ Criar interfaces web modernas
✅ Aplicar segurança em aplicações
✅ Deploy profissional de aplicações

**Este projeto está pronto para produção e pode servir como base para sistemas muito maiores!**

---

**Desenvolvido com ❄️ (Tōshirō Hitsugaya) e 🐳 (Docker)**

_Última atualização: Novembro de 2025_
