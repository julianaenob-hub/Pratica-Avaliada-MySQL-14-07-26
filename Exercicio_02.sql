-- =====================================================
-- SISTEMA DE FUNCIONÁRIOS E DEPARTAMENTOS
-- =====================================================

-- Criando o banco de dados
CREATE DATABASE db_empresa;

USE db_empresa;

-- =====================================================
-- Criando a tabela de departamentos
-- =====================================================

CREATE TABLE tb_departamento (
	id_departamento BIGINT AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    localizacao VARCHAR(100) NOT NULL,
    ramal INT NOT NULL,
    gerente VARCHAR(100) NOT NULL,
    orcamento DECIMAL(10,2) NOT NULL,
    ativo BOOLEAN DEFAULT TRUE,
    PRIMARY KEY (id_departamento)
);

-- =====================================================
-- Criando a tabela de funcionarios
-- =====================================================

CREATE TABLE tb_funcionario (
	id_funcionario BIGINT AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    salario DECIMAL(10,2) NOT NULL,
    cargo VARCHAR(100) NOT NULL,
    idade INT NOT NULL,
    email VARCHAR(100) NOT NULL,
    data_admissao DATE NOT NULL,
    ativo BOOLEAN DEFAULT TRUE,
    id_departamento BIGINT,
    PRIMARY KEY (id_funcionario),
    FOREIGN KEY (id_departamento)
    REFERENCES tb_departamento(id_departamento)
);

-- =====================================================
-- Inserindo departamentos
-- =====================================================

INSERT INTO tb_departamento
(nome, localizacao, ramal, gerente, orcamento, ativo)
VALUES
("Tecnologia","São Paulo",101,"Marcos Silva",500000.00,TRUE),
("Recursos Humanos","São Paulo",102,"Ana Souza",180000.00,TRUE),
("Financeiro","Rio de Janeiro",103,"Carlos Lima",350000.00,TRUE),
("Marketing","Curitiba",104,"Fernanda Rocha",250000.00,TRUE),
("Comercial","Campinas",105,"Juliana Alves",400000.00,TRUE),
("Logística","Sorocaba",106,"Ricardo Gomes",320000.00,TRUE),
("Jurídico","São Paulo",107,"Patrícia Melo",270000.00,TRUE),
("Compras","Barueri",108,"Roberto Dias",220000.00,TRUE),
("Qualidade","Osasco",109,"Camila Freitas",190000.00,TRUE),
("Suporte","Santos",110,"Bruno Martins",160000.00,TRUE);

-- =====================================================
-- Inserindo funcionários
-- =====================================================

INSERT INTO tb_funcionario
(nome, salario, cargo, idade, email, data_admissao, ativo, id_departamento)
VALUES
("João",4200.00,"Desenvolvedor Java",25,"joao@email.com","2024-01-10",TRUE,1),
("Maria",3500.00,"Analista RH",30,"maria@email.com","2023-05-12",TRUE,2),
("Carlos",5800.00,"Analista Financeiro",35,"carlos@email.com","2022-08-20",TRUE,3),
("Fernanda",4100.00,"Designer",27,"fernanda@email.com","2024-02-18",TRUE,4),
("Lucas",3900.00,"Vendedor",24,"lucas@email.com","2025-01-08",TRUE,5),
("Camila",4500.00,"Coordenadora Logística",31,"camila@email.com","2023-09-11",TRUE,6),
("Ricardo",6200.00,"Advogado",38,"ricardo@email.com","2021-11-05",TRUE,7),
("Patrícia",3700.00,"Compradora",29,"patricia@email.com","2024-06-15",TRUE,8),
("Bruno",3400.00,"Analista de Qualidade",26,"bruno@email.com","2025-02-03",TRUE,9),
("Juliana",3000.00,"Suporte Técnico",23,"juliana@email.com","2025-04-01",TRUE,10);

-- =====================================================
-- Listando todos os departamentos
-- =====================================================

SELECT * FROM tb_departamento;

-- =====================================================
-- Listando todos os funcionários
-- =====================================================

SELECT * FROM tb_funcionario;

-- =====================================================
-- Funcionários com salário maior que R$ 4.000,00
-- =====================================================

SELECT *
FROM tb_funcionario
WHERE salario > 4000;

-- =====================================================
-- Atualizando o salário do funcionário João
-- =====================================================

UPDATE tb_funcionario
SET salario = 4700.00
WHERE id_funcionario = 1;

-- Conferindo a atualização

SELECT *
FROM tb_funcionario
WHERE id_funcionario = 1;

-- =====================================================
-- Removendo o funcionário Juliana
-- =====================================================

DELETE FROM tb_funcionario
WHERE id_funcionario = 10;

-- Conferindo a exclusão

SELECT *
FROM tb_funcionario;

-- =====================================================
-- Relacionando funcionários e departamentos
-- =====================================================

SELECT
	tb_funcionario.nome AS Funcionário,
    tb_funcionario.salario AS Salário,
    tb_departamento.nome AS Departamento
FROM tb_funcionario
INNER JOIN tb_departamento
ON tb_funcionario.id_departamento = tb_departamento.id_departamento;

-- =====================================================

-- Funcionários ordenados pelo maior salário

SELECT *
FROM tb_funcionario
ORDER BY salario DESC;

-- Funcionários ativos

SELECT *
FROM tb_funcionario
WHERE ativo = TRUE;

-- Departamentos ativos

SELECT *
FROM tb_departamento
WHERE ativo = TRUE;

-- Funcionários com idade maior que 30 anos

SELECT *
FROM tb_funcionario
WHERE idade > 30;

-- Funcionários admitidos a partir de 2024

SELECT *
FROM tb_funcionario
WHERE data_admissao >= "2024-01-01";

-- Departamentos com orcamento acima de R$ 300.000,00

SELECT *
FROM tb_departamento
WHERE orcamento > 300000;

-- Funcionários em ordem alfabeetica

SELECT *
FROM tb_funcionario
ORDER BY nome ASC;

-- JOIN com mais info

SELECT
	tb_funcionario.nome AS Funcionário,
    tb_funcionario.cargo AS Cargo,
    tb_funcionario.salario AS Salário,
    tb_departamento.nome AS Departamento,
    tb_departamento.localizacao AS Localização
FROM tb_funcionario
INNER JOIN tb_departamento
ON tb_funcionario.id_departamento = tb_departamento.id_departamento;



