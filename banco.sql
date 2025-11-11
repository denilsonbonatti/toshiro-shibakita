-- =========================================
-- SCHEMA ROBUSTO PARA SISTEMA DE ALUNOS
-- =========================================

-- Criar database se não existir
CREATE DATABASE IF NOT EXISTS meubanco 
CHARACTER SET utf8mb4 
COLLATE utf8mb4_unicode_ci;

USE meubanco;

-- Tabela de Estados/UF
CREATE TABLE IF NOT EXISTS estados (
    EstadoID INT AUTO_INCREMENT PRIMARY KEY,
    Nome VARCHAR(50) NOT NULL,
    UF CHAR(2) NOT NULL UNIQUE,
    Regiao ENUM('Norte', 'Nordeste', 'Centro-Oeste', 'Sudeste', 'Sul') NOT NULL,
    INDEX idx_uf (UF),
    INDEX idx_regiao (Regiao)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabela de Cidades
CREATE TABLE IF NOT EXISTS cidades (
    CidadeID INT AUTO_INCREMENT PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    EstadoID INT NOT NULL,
    Populacao INT,
    INDEX idx_estado (EstadoID),
    INDEX idx_nome (Nome),
    FOREIGN KEY (EstadoID) REFERENCES estados(EstadoID) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabela de Cursos
CREATE TABLE IF NOT EXISTS cursos (
    CursoID INT AUTO_INCREMENT PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    Descricao TEXT,
    CargaHoraria INT NOT NULL,
    Nivel ENUM('Básico', 'Intermediário', 'Avançado') DEFAULT 'Básico',
    Ativo BOOLEAN DEFAULT TRUE,
    DataCriacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_nivel (Nivel),
    INDEX idx_ativo (Ativo)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabela de Alunos (melhorada)
CREATE TABLE IF NOT EXISTS alunos (
    AlunoID INT AUTO_INCREMENT PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    Sobrenome VARCHAR(100) NOT NULL,
    Email VARCHAR(150) UNIQUE,
    Telefone VARCHAR(20),
    DataNascimento DATE,
    CPF VARCHAR(14) UNIQUE,
    Genero ENUM('Masculino', 'Feminino', 'Outro', 'Prefiro não informar'),
    
    -- Endereço
    Endereco VARCHAR(200),
    Numero VARCHAR(10),
    Complemento VARCHAR(50),
    Bairro VARCHAR(100),
    CEP VARCHAR(10),
    CidadeID INT,
    
    -- Informações técnicas
    HostName VARCHAR(100),
    IPAddress VARCHAR(45),
    UserAgent TEXT,
    Pais VARCHAR(50) DEFAULT 'Brasil',
    
    -- Status e metadata
    Status ENUM('Ativo', 'Inativo', 'Suspenso', 'Concluído') DEFAULT 'Ativo',
    DataCadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UltimaAtualizacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    Observacoes TEXT,
    
    -- Índices para performance
    INDEX idx_nome (Nome, Sobrenome),
    INDEX idx_email (Email),
    INDEX idx_cpf (CPF),
    INDEX idx_status (Status),
    INDEX idx_cidade (CidadeID),
    INDEX idx_data_cadastro (DataCadastro),
    
    FOREIGN KEY (CidadeID) REFERENCES cidades(CidadeID) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabela de Matrículas (relacionamento Aluno-Curso)
CREATE TABLE IF NOT EXISTS matriculas (
    MatriculaID INT AUTO_INCREMENT PRIMARY KEY,
    AlunoID INT NOT NULL,
    CursoID INT NOT NULL,
    DataMatricula TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    DataInicio DATE,
    DataPrevisaoConclusao DATE,
    DataConclusao DATE,
    Status ENUM('Matriculado', 'Cursando', 'Concluído', 'Trancado', 'Cancelado') DEFAULT 'Matriculado',
    NotaFinal DECIMAL(5,2),
    Frequencia DECIMAL(5,2),
    Observacoes TEXT,
    
    INDEX idx_aluno (AlunoID),
    INDEX idx_curso (CursoID),
    INDEX idx_status (Status),
    INDEX idx_data_matricula (DataMatricula),
    
    FOREIGN KEY (AlunoID) REFERENCES alunos(AlunoID) ON DELETE CASCADE,
    FOREIGN KEY (CursoID) REFERENCES cursos(CursoID) ON DELETE CASCADE,
    
    UNIQUE KEY unique_matricula (AlunoID, CursoID)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabela de Logs de Acesso
CREATE TABLE IF NOT EXISTS logs_acesso (
    LogID INT AUTO_INCREMENT PRIMARY KEY,
    AlunoID INT,
    HostName VARCHAR(100),
    IPAddress VARCHAR(45),
    UserAgent TEXT,
    Pagina VARCHAR(255),
    Acao VARCHAR(50),
    DataHora TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    INDEX idx_aluno (AlunoID),
    INDEX idx_data (DataHora),
    INDEX idx_ip (IPAddress),
    
    FOREIGN KEY (AlunoID) REFERENCES alunos(AlunoID) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =========================================
-- DADOS INICIAIS (SEED DATA)
-- =========================================

-- Inserir Estados
INSERT INTO estados (Nome, UF, Regiao) VALUES
('São Paulo', 'SP', 'Sudeste'),
('Rio de Janeiro', 'RJ', 'Sudeste'),
('Minas Gerais', 'MG', 'Sudeste'),
('Bahia', 'BA', 'Nordeste'),
('Paraná', 'PR', 'Sul'),
('Rio Grande do Sul', 'RS', 'Sul'),
('Pernambuco', 'PE', 'Nordeste'),
('Ceará', 'CE', 'Nordeste'),
('Amazonas', 'AM', 'Norte'),
('Goiás', 'GO', 'Centro-Oeste'),
('Distrito Federal', 'DF', 'Centro-Oeste')
ON DUPLICATE KEY UPDATE Nome=VALUES(Nome);

-- Inserir Cidades
INSERT INTO cidades (Nome, EstadoID, Populacao) VALUES
('São Paulo', 1, 12396372),
('Campinas', 1, 1223237),
('Santos', 1, 433966),
('Rio de Janeiro', 2, 6775561),
('Niterói', 2, 515317),
('Belo Horizonte', 3, 2722836),
('Uberlândia', 3, 699097),
('Salvador', 4, 2900319),
('Curitiba', 5, 1963726),
('Porto Alegre', 6, 1492530),
('Recife', 7, 1653461),
('Fortaleza', 8, 2703391),
('Manaus', 9, 2255903),
('Goiânia', 10, 1555626),
('Brasília', 11, 3094325);

-- Inserir Cursos
INSERT INTO cursos (Nome, Descricao, CargaHoraria, Nivel) VALUES
('Desenvolvimento Web Full Stack', 'Curso completo de desenvolvimento web com HTML, CSS, JavaScript, Node.js e React', 360, 'Intermediário'),
('Python para Data Science', 'Aprenda análise de dados, machine learning e visualização com Python', 240, 'Intermediário'),
('DevOps e Cloud Computing', 'Docker, Kubernetes, AWS, CI/CD e automação de infraestrutura', 300, 'Avançado'),
('Design UX/UI', 'Fundamentos de design de interfaces e experiência do usuário', 180, 'Básico'),
('Banco de Dados MySQL', 'Modelagem, consultas avançadas e otimização de bancos de dados', 120, 'Intermediário'),
('Segurança da Informação', 'Princípios de segurança, criptografia e ethical hacking', 200, 'Avançado'),
('Mobile com React Native', 'Desenvolvimento de aplicativos mobile multiplataforma', 280, 'Intermediário'),
('Marketing Digital', 'SEO, Google Ads, redes sociais e analytics', 160, 'Básico');

-- =========================================
-- VIEWS ÚTEIS
-- =========================================

-- View: Alunos com informações completas
CREATE OR REPLACE VIEW vw_alunos_completo AS
SELECT 
    a.AlunoID,
    CONCAT(a.Nome, ' ', a.Sobrenome) AS NomeCompleto,
    a.Email,
    a.Telefone,
    a.CPF,
    TIMESTAMPDIFF(YEAR, a.DataNascimento, CURDATE()) AS Idade,
    CONCAT(a.Endereco, ', ', a.Numero, ' - ', a.Bairro) AS EnderecoCompleto,
    c.Nome AS Cidade,
    e.UF AS Estado,
    e.Regiao,
    a.Status,
    a.DataCadastro,
    COUNT(DISTINCT m.MatriculaID) AS TotalMatriculas,
    COUNT(DISTINCT CASE WHEN m.Status = 'Concluído' THEN m.MatriculaID END) AS CursosConcluidos
FROM alunos a
LEFT JOIN cidades c ON a.CidadeID = c.CidadeID
LEFT JOIN estados e ON c.EstadoID = e.EstadoID
LEFT JOIN matriculas m ON a.AlunoID = m.AlunoID
GROUP BY a.AlunoID;

-- View: Estatísticas de Cursos
CREATE OR REPLACE VIEW vw_estatisticas_cursos AS
SELECT 
    c.CursoID,
    c.Nome AS Curso,
    c.Nivel,
    c.CargaHoraria,
    COUNT(m.MatriculaID) AS TotalMatriculas,
    COUNT(CASE WHEN m.Status = 'Cursando' THEN 1 END) AS AlunosCursando,
    COUNT(CASE WHEN m.Status = 'Concluído' THEN 1 END) AS AlunosConcluidos,
    ROUND(AVG(m.NotaFinal), 2) AS MediaNotas,
    ROUND(AVG(m.Frequencia), 2) AS MediaFrequencia
FROM cursos c
LEFT JOIN matriculas m ON c.CursoID = m.CursoID
GROUP BY c.CursoID;

-- =========================================
-- STORED PROCEDURES
-- =========================================

DELIMITER //

-- Procedure: Matricular Aluno
CREATE PROCEDURE sp_matricular_aluno(
    IN p_aluno_id INT,
    IN p_curso_id INT,
    IN p_data_inicio DATE
)
BEGIN
    DECLARE v_data_conclusao DATE;
    DECLARE v_carga_horaria INT;
    
    -- Buscar carga horária do curso
    SELECT CargaHoraria INTO v_carga_horaria 
    FROM cursos 
    WHERE CursoID = p_curso_id;
    
    -- Calcular data prevista de conclusão (assumindo 4 horas/dia)
    SET v_data_conclusao = DATE_ADD(p_data_inicio, INTERVAL (v_carga_horaria / 4) DAY);
    
    -- Inserir matrícula
    INSERT INTO matriculas (AlunoID, CursoID, DataInicio, DataPrevisaoConclusao, Status)
    VALUES (p_aluno_id, p_curso_id, p_data_inicio, v_data_conclusao, 'Cursando');
    
    SELECT 'Matrícula realizada com sucesso!' AS Mensagem;
END //

-- Procedure: Registrar Log de Acesso
CREATE PROCEDURE sp_registrar_log(
    IN p_aluno_id INT,
    IN p_hostname VARCHAR(100),
    IN p_ip VARCHAR(45),
    IN p_user_agent TEXT,
    IN p_pagina VARCHAR(255),
    IN p_acao VARCHAR(50)
)
BEGIN
    INSERT INTO logs_acesso (AlunoID, HostName, IPAddress, UserAgent, Pagina, Acao)
    VALUES (p_aluno_id, p_hostname, p_ip, p_user_agent, p_pagina, p_acao);
END //

DELIMITER ;

-- =========================================
-- TRIGGERS
-- =========================================

DELIMITER //

-- Trigger: Atualizar status do aluno ao concluir curso
CREATE TRIGGER trg_atualizar_status_aluno
AFTER UPDATE ON matriculas
FOR EACH ROW
BEGIN
    DECLARE v_total_cursos INT;
    DECLARE v_cursos_concluidos INT;
    
    IF NEW.Status = 'Concluído' AND OLD.Status != 'Concluído' THEN
        SELECT 
            COUNT(*),
            SUM(CASE WHEN Status = 'Concluído' THEN 1 ELSE 0 END)
        INTO v_total_cursos, v_cursos_concluidos
        FROM matriculas
        WHERE AlunoID = NEW.AlunoID;
        
        IF v_total_cursos = v_cursos_concluidos THEN
            UPDATE alunos 
            SET Status = 'Concluído' 
            WHERE AlunoID = NEW.AlunoID;
        END IF;
    END IF;
END //

DELIMITER ;

-- =========================================
-- ÍNDICES ADICIONAIS PARA PERFORMANCE
-- =========================================

-- Índice composto para buscas comuns
CREATE INDEX idx_aluno_status_data ON alunos(Status, DataCadastro);
CREATE INDEX idx_matricula_status_data ON matriculas(Status, DataMatricula);

-- =========================================
-- COMENTÁRIOS NAS TABELAS
-- =========================================

ALTER TABLE alunos COMMENT = 'Tabela principal de alunos com informações completas';
ALTER TABLE cursos COMMENT = 'Catálogo de cursos disponíveis';
ALTER TABLE matriculas COMMENT = 'Relacionamento entre alunos e cursos';
ALTER TABLE logs_acesso COMMENT = 'Registro de acessos e ações dos usuários';

-- =========================================
-- FIM DO SCRIPT
-- =========================================
