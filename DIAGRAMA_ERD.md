# 📊 Diagrama de Relacionamento (ERD)

```
┌──────────────────────────────────────────────────────────────────────────────┐
│                         SISTEMA DE GESTÃO DE ALUNOS                          │
│                           Diagrama Entidade-Relacionamento                    │
└──────────────────────────────────────────────────────────────────────────────┘


┌─────────────────────┐
│      ESTADOS        │
├─────────────────────┤
│ PK EstadoID (INT)   │
│    Nome (VARCHAR)   │
│    UF (CHAR(2))     │◄──────────┐
│    Regiao (ENUM)    │           │
└─────────────────────┘           │
                                  │ FK EstadoID
                                  │
┌─────────────────────┐           │
│      CIDADES        │           │
├─────────────────────┤───────────┘
│ PK CidadeID (INT)   │
│    Nome (VARCHAR)   │◄──────────┐
│ FK EstadoID         │           │
│    Populacao (INT)  │           │
└─────────────────────┘           │
                                  │ FK CidadeID
                                  │
┌──────────────────────────────────────────────┐
│               ALUNOS (Principal)              │
├──────────────────────────────────────────────┤
│ PK AlunoID (INT) AUTO_INCREMENT              │
│ ┌─ Dados Pessoais ─────────────────────────┐│
│ │  Nome (VARCHAR 100)                      ││
│ │  Sobrenome (VARCHAR 100)                 ││
│ │  Email (VARCHAR 150) UNIQUE              ││
│ │  Telefone (VARCHAR 20)                   ││
│ │  DataNascimento (DATE)                   ││
│ │  CPF (VARCHAR 14) UNIQUE                 ││
│ │  Genero (ENUM)                           ││
│ └──────────────────────────────────────────┘│
│ ┌─ Endereço ───────────────────────────────┐│
│ │  Endereco (VARCHAR 200)                  ││
│ │  Numero (VARCHAR 10)                     ││
│ │  Complemento (VARCHAR 50)                ││
│ │  Bairro (VARCHAR 100)                    ││
│ │  CEP (VARCHAR 10)                        ││
│ │  CidadeID (FK) ──────────────────────────┘│
│ └──────────────────────────────────────────┘│
│ ┌─ Informações Técnicas ───────────────────┐│
│ │  HostName (VARCHAR 100)                  ││
│ │  IPAddress (VARCHAR 45)                  ││
│ │  UserAgent (TEXT)                        ││
│ │  Pais (VARCHAR 50)                       ││
│ └──────────────────────────────────────────┘│
│ ┌─ Metadata ───────────────────────────────┐│
│ │  Status (ENUM)                           ││
│ │  DataCadastro (TIMESTAMP)                ││
│ │  UltimaAtualizacao (TIMESTAMP)           ││
│ │  Observacoes (TEXT)                      ││
│ └──────────────────────────────────────────┘│
│                                               │
│ Índices: nome, email, cpf, status, cidade,   │
│          data_cadastro                        │
└───────────────────┬───────────────────────────┘
                    │
                    │ FK AlunoID
                    │
                    ├──────────────────────────┐
                    │                          │
                    ▼                          ▼
┌─────────────────────────────┐   ┌────────────────────────┐
│       MATRICULAS            │   │     LOGS_ACESSO        │
├─────────────────────────────┤   ├────────────────────────┤
│ PK MatriculaID (INT)        │   │ PK LogID (INT)         │
│ FK AlunoID (INT)            │   │ FK AlunoID (INT)       │
│ FK CursoID (INT)            │◄──┤    HostName (VARCHAR)  │
│    DataMatricula (TIMESTAMP)│   │    IPAddress (VARCHAR) │
│    DataInicio (DATE)        │   │    UserAgent (TEXT)    │
│    DataPrevisaoConclusao    │   │    Pagina (VARCHAR)    │
│    DataConclusao (DATE)     │   │    Acao (VARCHAR)      │
│    Status (ENUM)            │   │    DataHora (TIMESTAMP)│
│    NotaFinal (DECIMAL)      │   └────────────────────────┘
│    Frequencia (DECIMAL)     │
│    Observacoes (TEXT)       │
│                             │
│ UNIQUE(AlunoID, CursoID)    │
└──────────────┬──────────────┘
               │
               │ FK CursoID
               │
               ▼
┌─────────────────────────────┐
│         CURSOS              │
├─────────────────────────────┤
│ PK CursoID (INT)            │
│    Nome (VARCHAR 100)       │
│    Descricao (TEXT)         │
│    CargaHoraria (INT)       │
│    Nivel (ENUM)             │
│      - Básico               │
│      - Intermediário        │
│      - Avançado             │
│    Ativo (BOOLEAN)          │
│    DataCriacao (TIMESTAMP)  │
└─────────────────────────────┘


┌──────────────────────────────────────────────────────────────────┐
│                            VIEWS                                  │
├──────────────────────────────────────────────────────────────────┤
│                                                                   │
│  📊 vw_alunos_completo                                           │
│     ├─ Combina: ALUNOS + CIDADES + ESTADOS + MATRICULAS         │
│     └─ Retorna: Dados completos + estatísticas                   │
│                                                                   │
│  📊 vw_estatisticas_cursos                                       │
│     ├─ Combina: CURSOS + MATRICULAS                             │
│     └─ Retorna: Métricas de cada curso                           │
│                                                                   │
└──────────────────────────────────────────────────────────────────┘


┌──────────────────────────────────────────────────────────────────┐
│                      STORED PROCEDURES                            │
├──────────────────────────────────────────────────────────────────┤
│                                                                   │
│  🔧 sp_matricular_aluno(aluno_id, curso_id, data_inicio)        │
│     └─ Matricula aluno + calcula data de conclusão              │
│                                                                   │
│  🔧 sp_registrar_log(aluno_id, hostname, ip, user_agent, ...)   │
│     └─ Registra ação do usuário no sistema                      │
│                                                                   │
└──────────────────────────────────────────────────────────────────┘


┌──────────────────────────────────────────────────────────────────┐
│                          TRIGGERS                                 │
├──────────────────────────────────────────────────────────────────┤
│                                                                   │
│  ⚡ trg_atualizar_status_aluno                                   │
│     └─ AFTER UPDATE ON matriculas                                │
│     └─ Atualiza status do aluno quando todos cursos concluídos  │
│                                                                   │
└──────────────────────────────────────────────────────────────────┘


═══════════════════════════════════════════════════════════════════
                         RELACIONAMENTOS
═══════════════════════════════════════════════════════════════════

1:N  Estados ──────► Cidades
     (1 estado tem N cidades)

1:N  Cidades ──────► Alunos
     (1 cidade tem N alunos)

1:N  Alunos ───────► Matriculas
     (1 aluno pode ter N matrículas)

1:N  Cursos ───────► Matriculas
     (1 curso pode ter N matrículas)

1:N  Alunos ───────► Logs_Acesso
     (1 aluno pode ter N logs)

N:M  Alunos ◄─────► Cursos
     (através da tabela MATRICULAS)


═══════════════════════════════════════════════════════════════════
                      ÍNDICES IMPORTANTES
═══════════════════════════════════════════════════════════════════

ALUNOS:
  • idx_nome (Nome, Sobrenome)
  • idx_email (Email) UNIQUE
  • idx_cpf (CPF) UNIQUE
  • idx_status (Status)
  • idx_cidade (CidadeID)
  • idx_data_cadastro (DataCadastro)
  • idx_aluno_status_data (Status, DataCadastro)

MATRICULAS:
  • idx_aluno (AlunoID)
  • idx_curso (CursoID)
  • idx_status (Status)
  • idx_data_matricula (DataMatricula)
  • idx_matricula_status_data (Status, DataMatricula)
  • unique_matricula (AlunoID, CursoID) UNIQUE

CURSOS:
  • idx_nivel (Nivel)
  • idx_ativo (Ativo)

CIDADES:
  • idx_estado (EstadoID)
  • idx_nome (Nome)

ESTADOS:
  • idx_uf (UF) UNIQUE
  • idx_regiao (Regiao)

LOGS_ACESSO:
  • idx_aluno (AlunoID)
  • idx_data (DataHora)
  • idx_ip (IPAddress)


═══════════════════════════════════════════════════════════════════
                    ENUMS UTILIZADOS
═══════════════════════════════════════════════════════════════════

ALUNOS.Status:
  • 'Ativo'
  • 'Inativo'
  • 'Suspenso'
  • 'Concluído'

ALUNOS.Genero:
  • 'Masculino'
  • 'Feminino'
  • 'Outro'
  • 'Prefiro não informar'

CURSOS.Nivel:
  • 'Básico'
  • 'Intermediário'
  • 'Avançado'

MATRICULAS.Status:
  • 'Matriculado'
  • 'Cursando'
  • 'Concluído'
  • 'Trancado'
  • 'Cancelado'

ESTADOS.Regiao:
  • 'Norte'
  • 'Nordeste'
  • 'Centro-Oeste'
  • 'Sudeste'
  • 'Sul'


═══════════════════════════════════════════════════════════════════
                    CONSTRAINTS & RULES
═══════════════════════════════════════════════════════════════════

✓ Foreign Keys com ON DELETE CASCADE/SET NULL
✓ UNIQUE constraints em Email e CPF
✓ AUTO_INCREMENT em todas as PKs
✓ DEFAULT values onde apropriado
✓ NOT NULL em campos obrigatórios
✓ Character set: utf8mb4_unicode_ci (suporta emojis)
✓ Engine: InnoDB (transações ACID)
✓ Timestamps automáticos (CURRENT_TIMESTAMP)


═══════════════════════════════════════════════════════════════════
                    DADOS PRÉ-CARREGADOS
═══════════════════════════════════════════════════════════════════

ESTADOS:     11 registros (todas regiões do Brasil)
CIDADES:     15 registros (principais capitais e cidades)
CURSOS:       8 registros (níveis variados)
ALUNOS:       Gerados dinamicamente via PHP
MATRICULAS:   Gerados via stored procedure
LOGS:         Registrados automaticamente


═══════════════════════════════════════════════════════════════════
```
