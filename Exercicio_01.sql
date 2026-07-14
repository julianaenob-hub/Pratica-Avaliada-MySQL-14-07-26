-- =====================================================
-- GESTÃO DE CURSOS E ALUNOS
-- =====================================================

-- Criando o banco de dados
CREATE DATABASE db_gestao_cursos;

-- Selecionando o banco de dados
USE db_gestao_cursos;

-- =====================================================
-- Criando a tabela de cursos
-- =====================================================

CREATE TABLE tb_curso (
	id_curso BIGINT AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    carga_horaria INT NOT NULL,
    modalidade VARCHAR(50) NOT NULL,
    nivel VARCHAR(50) NOT NULL,
    valor DECIMAL(8,2) NOT NULL,
    duracao_meses INT NOT NULL,
    certificado BOOLEAN DEFAULT TRUE,
    PRIMARY KEY (id_curso)
);

-- =====================================================
-- Criando a tabela de alunos
-- =====================================================

CREATE TABLE tb_aluno (
	id_aluno BIGINT AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    idade INT NOT NULL,
    email VARCHAR(100) NOT NULL,
    telefone VARCHAR(20),
    cidade VARCHAR(100) NOT NULL,
    data_matricula DATE NOT NULL,
    ativo BOOLEAN DEFAULT TRUE,
    id_curso BIGINT,
    PRIMARY KEY (id_aluno),
    FOREIGN KEY (id_curso) REFERENCES tb_curso(id_curso)
);

-- INSERINDO CURSOS
INSERT INTO tb_curso
(nome, carga_horaria, modalidade, nivel, valor, duracao_meses, certificado)
VALUES
("Java Full Stack",400,"Online","Intermediário",2500.00,6,TRUE),
("Desenvolvimento Web",320,"Presencial","Básico",1800.00,5,TRUE),
("Banco de Dados",240,"Online","Intermediário",1500.00,4,TRUE),
("Python",300,"Híbrido","Básico",2100.00,5,TRUE),
("Análise de Dados",280,"Online","Intermediário",2200.00,5,TRUE),
("UX/UI Design",200,"Presencial","Básico",1700.00,4,TRUE),
("Redes de Computadores",180,"Presencial","Avançado",2600.00,6,TRUE),
("Cibersegurança",350,"Online","Avançado",3200.00,7,TRUE),
("Cloud Computing",260,"Híbrido","Intermediário",2800.00,5,TRUE),
("Inteligência Artificial",500,"Online","Avançado",4500.00,8,TRUE);


-- INSERINDO ALUNOS
INSERT INTO tb_aluno
(nome, idade, email, telefone, cidade, data_matricula, ativo, id_curso)
VALUES
("Ana",20,"ana@email.com","11999990001","São Paulo","2025-02-10",TRUE,1),
("Carlos",17,"carlos@email.com","11999990002","Osasco","2025-02-15",TRUE,2),
("Mariana",23,"mariana@email.com","11999990003","Embu das Artes","2025-03-01",TRUE,3),
("Lucas",19,"lucas@email.com","11999990004","Cotia","2025-03-12",TRUE,4),
("Fernanda",16,"fernanda@email.com","11999990005","Taboão da Serra","2025-03-20",TRUE,5),
("João",25,"joao@email.com","11999990006","Barueri","2025-04-02",TRUE,6),
("Camila",21,"camila@email.com","11999990007","Carapicuíba","2025-04-15",TRUE,7),
("Rafael",18,"rafael@email.com","11999990008","Itapevi","2025-05-01",TRUE,8),
("Juliana",27,"juliana@email.com","11999990009","Jandira","2025-05-18",TRUE,9),
("Pedro",15,"pedro@email.com","11999990010","Santana de Parnaíba","2025-06-05",TRUE,10);

-- =====================================================
-- Listando todos os cursos cadastrados
-- =====================================================

SELECT * FROM tb_curso;

-- =====================================================
-- Listando todos os alunos cadastrados
-- =====================================================

SELECT * FROM tb_aluno;

-- =====================================================
-- Listando apenas os alunos maiores de idade
-- =====================================================

SELECT *
FROM tb_aluno
WHERE idade >= 18;

-- =====================================================
-- Atualizando um registro
-- Alterando a cidade da aluna Ana
-- =====================================================

UPDATE tb_aluno
SET cidade = "Embu das Artes"
WHERE id_aluno = 1;

-- Conferindo a atualização

SELECT *
FROM tb_aluno
WHERE id_aluno = 1;

-- =====================================================
-- Removendo um registro
-- Excluindo o aluno Pedro
-- =====================================================

DELETE FROM tb_aluno
WHERE id_aluno = 10;

-- Conferindo a exclusão

SELECT *
FROM tb_aluno;

-- =====================================================
-- Relacionando alunos e cursos com JOIN
-- =====================================================

SELECT
	tb_aluno.nome AS Aluno,
    tb_aluno.idade AS Idade,
    tb_curso.nome AS Curso,
    tb_curso.carga_horaria AS "Carga Horária"
FROM tb_aluno
INNER JOIN tb_curso
ON tb_aluno.id_curso = tb_curso.id_curso;


-- Listando apenas cursos com carga horaria maior que 300 horas

SELECT *
FROM tb_curso
WHERE carga_horaria > 300;

-- Listando alunos ativos

SELECT *
FROM tb_aluno
WHERE ativo = TRUE;

-- Ordenando os alunos por idade

SELECT *
FROM tb_aluno
ORDER BY idade ASC;

-- Ordenando os cursos pelo valor (do mais caro para o mais barato)

SELECT *
FROM tb_curso
ORDER BY valor DESC;

