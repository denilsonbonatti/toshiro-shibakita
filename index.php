<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sistema de Alunos - Robusto</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            padding: 20px;
            min-height: 100vh;
        }
        .container {
            max-width: 1200px;
            margin: 0 auto;
            background: white;
            border-radius: 15px;
            padding: 30px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
        }
        h1 {
            color: #667eea;
            margin-bottom: 10px;
            text-align: center;
        }
        .info-box {
            background: #f8f9fa;
            padding: 15px;
            border-radius: 10px;
            margin-bottom: 20px;
            border-left: 4px solid #667eea;
        }
        .success {
            background: #d4edda;
            color: #155724;
            border-left-color: #28a745;
        }
        .error {
            background: #f8d7da;
            color: #721c24;
            border-left-color: #dc3545;
        }
        .stats {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 15px;
            margin: 20px 0;
        }
        .stat-card {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 20px;
            border-radius: 10px;
            text-align: center;
        }
        .stat-card h3 {
            font-size: 2em;
            margin-bottom: 5px;
        }
        .stat-card p {
            opacity: 0.9;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        th, td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }
        th {
            background: #667eea;
            color: white;
        }
        tr:hover {
            background: #f5f5f5;
        }
        .btn {
            display: inline-block;
            padding: 10px 20px;
            background: #667eea;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            margin: 10px 5px;
            border: none;
            cursor: pointer;
        }
        .btn:hover {
            background: #5568d3;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>🎓 Sistema de Gestão de Alunos</h1>
        
        <?php
        ini_set("display_errors", 1);
        error_reporting(E_ALL);

        // Configurações do banco
        $servername = "54.234.153.24";
        $username = "root";
        $password = "Senha123";
        $database = "meubanco";

        // Criar conexão
        $link = new mysqli($servername, $username, $password, $database);

        // Verificar conexão
        if (mysqli_connect_errno()) {
            echo '<div class="info-box error">';
            echo '<strong>Erro de Conexão:</strong> ' . mysqli_connect_error();
            echo '</div>';
            exit();
        }

        // Configurar charset
        $link->set_charset("utf8mb4");

        echo '<div class="info-box">';
        echo '<strong>✓ Conexão estabelecida com sucesso!</strong><br>';
        echo 'Versão do PHP: ' . phpversion() . '<br>';
        echo 'Versão do MySQL: ' . $link->server_info . '<br>';
        echo 'Host: ' . gethostname();
        echo '</div>';

        // ===================================
        // INSERIR NOVO ALUNO COM DADOS COMPLETOS
        // ===================================
        
        // Gerar dados aleatórios mais realistas
        $nomes = ['João', 'Maria', 'Pedro', 'Ana', 'Carlos', 'Juliana', 'Rafael', 'Fernanda', 'Lucas', 'Mariana'];
        $sobrenomes = ['Silva', 'Santos', 'Oliveira', 'Souza', 'Lima', 'Costa', 'Alves', 'Pereira', 'Rodrigues', 'Ferreira'];
        $ruas = ['Rua das Flores', 'Av. Paulista', 'Rua XV de Novembro', 'Av. Atlântica', 'Rua Augusta', 'Av. Brasil'];
        $bairros = ['Centro', 'Jardim Paulista', 'Copacabana', 'Vila Mariana', 'Ipanema', 'Botafogo'];
        $generos = ['Masculino', 'Feminino', 'Outro'];
        
        $nome = $nomes[array_rand($nomes)];
        $sobrenome = $sobrenomes[array_rand($sobrenomes)];
        $email = strtolower($nome . '.' . $sobrenome . rand(1, 999) . '@email.com');
        $telefone = '(11) 9' . rand(1000, 9999) . '-' . rand(1000, 9999);
        $cpf = sprintf('%03d.%03d.%03d-%02d', rand(100, 999), rand(100, 999), rand(100, 999), rand(10, 99));
        $genero = $generos[array_rand($generos)];
        $data_nascimento = date('Y-m-d', strtotime('-' . rand(18, 50) . ' years'));
        
        $endereco = $ruas[array_rand($ruas)];
        $numero = rand(10, 9999);
        $complemento = (rand(0, 1) ? 'Apto ' . rand(1, 100) : NULL);
        $bairro = $bairros[array_rand($bairros)];
        $cep = rand(10000, 99999) . '-' . rand(100, 999);
        $cidade_id = rand(1, 15); // IDs das cidades inseridas
        
        $host_name = gethostname();
        $ip_address = $_SERVER['REMOTE_ADDR'] ?? '127.0.0.1';
        $user_agent = $_SERVER['HTTP_USER_AGENT'] ?? 'Unknown';

        // Preparar e executar INSERT com prepared statement (segurança contra SQL Injection)
        $stmt = $link->prepare("
            INSERT INTO alunos 
            (Nome, Sobrenome, Email, Telefone, DataNascimento, CPF, Genero, 
             Endereco, Numero, Complemento, Bairro, CEP, CidadeID, 
             HostName, IPAddress, UserAgent, Status) 
            VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 'Ativo')
        ");

        $stmt->bind_param(
            "ssssssssssssssss",
            $nome, $sobrenome, $email, $telefone, $data_nascimento, $cpf, $genero,
            $endereco, $numero, $complemento, $bairro, $cep, $cidade_id,
            $host_name, $ip_address, $user_agent
        );

        if ($stmt->execute()) {
            $novo_id = $stmt->insert_id;
            echo '<div class="info-box success">';
            echo '<strong>✓ Novo aluno cadastrado com sucesso!</strong><br>';
            echo 'ID: ' . $novo_id . ' | Nome: ' . $nome . ' ' . $sobrenome . ' | Email: ' . $email;
            echo '</div>';
            
            // Registrar log de acesso
            $stmt_log = $link->prepare("
                INSERT INTO logs_acesso (AlunoID, HostName, IPAddress, UserAgent, Pagina, Acao)
                VALUES (?, ?, ?, ?, 'index.php', 'Cadastro')
            ");
            $stmt_log->bind_param("isss", $novo_id, $host_name, $ip_address, $user_agent);
            $stmt_log->execute();
            $stmt_log->close();
            
        } else {
            echo '<div class="info-box error">';
            echo '<strong>Erro ao cadastrar:</strong> ' . $stmt->error;
            echo '</div>';
        }

        $stmt->close();

        // ===================================
        // ESTATÍSTICAS DO SISTEMA
        // ===================================
        
        echo '<h2 style="margin-top: 30px; color: #667eea;">📊 Estatísticas do Sistema</h2>';
        echo '<div class="stats">';
        
        // Total de alunos
        $result = $link->query("SELECT COUNT(*) as total FROM alunos");
        $total_alunos = $result->fetch_assoc()['total'];
        echo '<div class="stat-card"><h3>' . $total_alunos . '</h3><p>Total de Alunos</p></div>';
        
        // Alunos ativos
        $result = $link->query("SELECT COUNT(*) as total FROM alunos WHERE Status = 'Ativo'");
        $alunos_ativos = $result->fetch_assoc()['total'];
        echo '<div class="stat-card"><h3>' . $alunos_ativos . '</h3><p>Alunos Ativos</p></div>';
        
        // Total de cursos
        $result = $link->query("SELECT COUNT(*) as total FROM cursos WHERE Ativo = 1");
        $total_cursos = $result->fetch_assoc()['total'];
        echo '<div class="stat-card"><h3>' . $total_cursos . '</h3><p>Cursos Disponíveis</p></div>';
        
        // Total de matrículas
        $result = $link->query("SELECT COUNT(*) as total FROM matriculas");
        $total_matriculas = $result->fetch_assoc()['total'];
        echo '<div class="stat-card"><h3>' . $total_matriculas . '</h3><p>Matrículas</p></div>';
        
        echo '</div>';

        // ===================================
        // LISTAR ÚLTIMOS 10 ALUNOS CADASTRADOS
        // ===================================
        
        echo '<h2 style="margin-top: 30px; color: #667eea;">👥 Últimos Alunos Cadastrados</h2>';
        
        $query = "
            SELECT 
                a.AlunoID,
                CONCAT(a.Nome, ' ', a.Sobrenome) AS NomeCompleto,
                a.Email,
                a.Telefone,
                c.Nome AS Cidade,
                e.UF,
                a.Status,
                DATE_FORMAT(a.DataCadastro, '%d/%m/%Y %H:%i') AS DataCadastro
            FROM alunos a
            LEFT JOIN cidades c ON a.CidadeID = c.CidadeID
            LEFT JOIN estados e ON c.EstadoID = e.EstadoID
            ORDER BY a.DataCadastro DESC
            LIMIT 10
        ";
        
        $result = $link->query($query);
        
        if ($result && $result->num_rows > 0) {
            echo '<table>';
            echo '<thead><tr>';
            echo '<th>ID</th><th>Nome</th><th>Email</th><th>Telefone</th><th>Cidade/UF</th><th>Status</th><th>Cadastro</th>';
            echo '</tr></thead>';
            echo '<tbody>';
            
            while ($row = $result->fetch_assoc()) {
                echo '<tr>';
                echo '<td>' . $row['AlunoID'] . '</td>';
                echo '<td>' . htmlspecialchars($row['NomeCompleto']) . '</td>';
                echo '<td>' . htmlspecialchars($row['Email']) . '</td>';
                echo '<td>' . htmlspecialchars($row['Telefone']) . '</td>';
                echo '<td>' . htmlspecialchars($row['Cidade']) . '/' . $row['UF'] . '</td>';
                echo '<td>' . $row['Status'] . '</td>';
                echo '<td>' . $row['DataCadastro'] . '</td>';
                echo '</tr>';
            }
            
            echo '</tbody></table>';
        } else {
            echo '<p>Nenhum aluno cadastrado ainda.</p>';
        }

        // ===================================
        // ESTATÍSTICAS DE CURSOS
        // ===================================
        
        echo '<h2 style="margin-top: 30px; color: #667eea;">📚 Cursos Disponíveis</h2>';
        
        $query = "
            SELECT 
                c.Nome AS Curso,
                c.Nivel,
                c.CargaHoraria,
                COUNT(m.MatriculaID) AS TotalMatriculas,
                COUNT(CASE WHEN m.Status = 'Cursando' THEN 1 END) AS Cursando,
                COUNT(CASE WHEN m.Status = 'Concluído' THEN 1 END) AS Concluidos
            FROM cursos c
            LEFT JOIN matriculas m ON c.CursoID = m.CursoID
            WHERE c.Ativo = 1
            GROUP BY c.CursoID
            ORDER BY TotalMatriculas DESC
        ";
        
        $result = $link->query($query);
        
        if ($result && $result->num_rows > 0) {
            echo '<table>';
            echo '<thead><tr>';
            echo '<th>Curso</th><th>Nível</th><th>Carga Horária</th><th>Matrículas</th><th>Cursando</th><th>Concluídos</th>';
            echo '</tr></thead>';
            echo '<tbody>';
            
            while ($row = $result->fetch_assoc()) {
                echo '<tr>';
                echo '<td>' . htmlspecialchars($row['Curso']) . '</td>';
                echo '<td>' . $row['Nivel'] . '</td>';
                echo '<td>' . $row['CargaHoraria'] . 'h</td>';
                echo '<td>' . $row['TotalMatriculas'] . '</td>';
                echo '<td>' . $row['Cursando'] . '</td>';
                echo '<td>' . $row['Concluidos'] . '</td>';
                echo '</tr>';
            }
            
            echo '</tbody></table>';
        }

        // Fechar conexão
        $link->close();
        ?>
        
        <div style="text-align: center; margin-top: 30px;">
            <button class="btn" onclick="location.reload()">🔄 Cadastrar Novo Aluno</button>
        </div>
    </div>
</body>
</html>
