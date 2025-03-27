# 🚀 Projeto de Microsserviços com Docker e Nginx

Este projeto tem como objetivo demonstrar a implementação de uma arquitetura de microsserviços utilizando **Docker**, **Nginx como balanceador de carga** e **MySQL como banco de dados**.

O projeto é uma evolução baseada no repositório original [toshiro-shibakita](https://github.com/denilsonbonatti/toshiro-shibakita), com melhorias significativas em segurança, estrutura e desempenho.

---

## 📌 Tecnologias Utilizadas
- **Docker**: Containerização dos serviços
- **PHP + Apache**: Servidor de aplicação
- **MySQL**: Banco de dados relacional
- **Nginx**: Balanceador de carga

---

## 📂 Estrutura do Projeto
```
/
├── dockerfile           # Configuração do container PHP + Apache
├── nginx.conf           # Configuração do balanceador de carga
├── banco.sql            # Script para criação do banco de dados
├── index.php            # Arquivo PHP principal
└── README.md            # Documentação do projeto
```

---

## ✅ Melhorias Implementadas

### 🔹 **1. Melhorias no `index.php`**
- Ocultadas credenciais do banco de dados usando **variáveis de ambiente**.
- Atualização do **charset para UTF-8**, evitando problemas com acentos.
- Melhor tratamento de erros para conexão com o MySQL.
- Removida exibição de erros no navegador para evitar exposição de informações sensíveis.

### 🔹 **2. Melhorias no `banco.sql`**
- Adicionada **chave primária** (`PRIMARY KEY`) ao campo `AlunoID`.
- Definido **`AUTO_INCREMENT`** para gerar IDs automaticamente.
- Adicionado campo `DataCadastro` para registrar a data de inserção.
- Padronizado para **UTF-8** e uso do **InnoDB** para melhor performance.

### 🔹 **3. Melhorias no `nginx.conf`**
- Configurado `server_name` para evitar conflitos.
- Adicionados **cabeçalhos de segurança** (X-Frame-Options, X-Content-Type-Options, X-XSS-Protection).
- Definidos **timeouts** para evitar que requisições fiquem presas indefinidamente.

### 🔹 **4. Melhorias no `Dockerfile`**
- Atualização para **PHP 8.2** com Apache.
- Instalação de extensões essenciais (PDO, MySQL, GD).
- Configuração de **logs para depuração**.
- Ajuste de **permissões** para evitar problemas de acesso.

---

## 🛠️ Como Executar o Projeto

1️⃣ **Clone o repositório**
```bash
git clone https://github.com/seuusuario/nome-do-repositorio.git
cd nome-do-repositorio
```

2️⃣ **Suba os containers**
```bash
docker-compose up -d
```

3️⃣ **Acesse a aplicação**
- No navegador: `http://localhost`

4️⃣ **Acesse o banco de dados**
```bash
docker exec -it nome-do-container-mysql mysql -u root -p
```

---

## 🌎 Contato
Se você gostou do projeto ou tem sugestões de melhoria, fique à vontade para contribuir! 😃


