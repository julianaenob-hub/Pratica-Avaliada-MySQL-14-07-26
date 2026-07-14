-- =====================================================
-- SISTEMA DE PRODUTOS E CATEGORIAS
-- =====================================================

-- Criando o banco de dados
CREATE DATABASE db_loja;

-- Selecionando o banco de dados
USE db_loja;

-- =====================================================
-- Criando a tabela de categorias
-- =====================================================

CREATE TABLE tb_categoria (
	id_categoria BIGINT AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    descricao VARCHAR(255) NOT NULL,
    setor VARCHAR(100) NOT NULL,
    corredor INT NOT NULL,
    ativo BOOLEAN DEFAULT TRUE,
    data_cadastro DATE NOT NULL,
    PRIMARY KEY (id_categoria)
);

-- =====================================================
-- Criando a tabela de produtos
-- =====================================================

CREATE TABLE tb_produto (
	id_produto BIGINT AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    preco DECIMAL(10,2) NOT NULL,
    marca VARCHAR(100) NOT NULL,
    estoque INT NOT NULL,
    fornecedor VARCHAR(100) NOT NULL,
    data_fabricacao DATE NOT NULL,
    ativo BOOLEAN DEFAULT TRUE,
    id_categoria BIGINT,
    PRIMARY KEY (id_produto),
    FOREIGN KEY (id_categoria) REFERENCES tb_categoria(id_categoria)
);

-- =====================================================
-- Inserindo categorias
-- =====================================================

INSERT INTO tb_categoria
(nome, descricao, setor, corredor, ativo, data_cadastro)
VALUES
("Informática","Produtos de tecnologia","Eletrônicos",1,TRUE,"2025-01-10"),
("Eletrodomésticos","Equipamentos domésticos","Casa",2,TRUE,"2025-01-10"),
("Móveis","Móveis para residência","Casa",3,TRUE,"2025-01-10"),
("Escritório","Materiais para escritório","Papelaria",4,TRUE,"2025-01-10"),
("Celulares","Smartphones e acessórios","Eletrônicos",5,TRUE,"2025-01-10"),
("Games","Consoles e jogos","Eletrônicos",6,TRUE,"2025-01-10"),
("Áudio","Caixas de som e fones","Eletrônicos",7,TRUE,"2025-01-10"),
("Periféricos","Acessórios para computador","Eletrônicos",8,TRUE,"2025-01-10"),
("Iluminação","Lâmpadas e luminárias","Casa",9,TRUE,"2025-01-10"),
("Decoração","Objetos decorativos","Casa",10,TRUE,"2025-01-10");

-- =====================================================
-- Inserindo produtos
-- =====================================================

INSERT INTO tb_produto
(nome, preco, marca, estoque, fornecedor, data_fabricacao, ativo, id_categoria)
VALUES
("Teclado Mecânico",250.00,"Logitech",20,"Tech Distribuidora","2025-01-15",TRUE,1),
("Geladeira",3200.00,"Brastemp",8,"Casa Eletro","2024-11-20",TRUE,2),
("Mesa de Escritório",850.00,"Movelart",15,"Móveis Brasil","2025-02-01",TRUE,3),
("Cadeira Gamer",1500.00,"DXRacer",10,"Game Center","2025-03-05",TRUE,4),
("Smartphone",2800.00,"Samsung",18,"Samsung Brasil","2025-04-12",TRUE,5),
("PlayStation 5",4200.00,"Sony",6,"Sony Brasil","2025-01-30",TRUE,6),
("Fone Bluetooth",350.00,"JBL",30,"Áudio Tech","2025-03-10",TRUE,7),
("Mouse Gamer",180.00,"Redragon",25,"Tech Distribuidora","2025-02-18",TRUE,8),
("Luminária LED",120.00,"Philips",40,"Ilumina Mais","2025-01-25",TRUE,9),
("Quadro Decorativo",200.00,"Decor House",12,"Casa Bela","2025-02-15",TRUE,10);

-- =====================================================
-- Listando todas as categorias
-- =====================================================

SELECT * FROM tb_categoria;

-- =====================================================
-- Listando todos os produtos
-- =====================================================

SELECT * FROM tb_produto;

-- =====================================================
-- Produtos com preço maior que R$ 500,00
-- =====================================================

SELECT *
FROM tb_produto
WHERE preco > 500;

-- =====================================================
-- Atualizando o preço de um produto
-- =====================================================

UPDATE tb_produto
SET preco = 270.00
WHERE id_produto = 1;

-- Conferindo a atualização

SELECT *
FROM tb_produto
WHERE id_produto = 1;

-- =====================================================
-- Removendo um produto
-- =====================================================

DELETE FROM tb_produto
WHERE id_produto = 10;

-- Conferindo a exclusão

SELECT *
FROM tb_produto;

-- =====================================================
-- Relacionando produtos e categorias
-- =====================================================

SELECT
	tb_produto.nome AS Produto,
    tb_produto.preco AS Preço,
    tb_categoria.nome AS Categoria
FROM tb_produto
INNER JOIN tb_categoria
ON tb_produto.id_categoria = tb_categoria.id_categoria;

-- ====================================================

-- Produtos ordenados pelo maior preço

SELECT * FROM tb_produto
ORDER BY preco DESC;

-- Produtos ativos

SELECT *
FROM tb_produto
WHERE ativo = TRUE;

-- Categorias ativas

SELECT *
FROM tb_categoria
WHERE ativo = TRUE;

-- Produtos com estoque maior que 20

SELECT *
FROM tb_produto
WHERE estoque > 20;

-- Produtos da marca Logitech

SELECT *
FROM tb_produto
WHERE marca = "Logitech";

-- Produtos fabricados a partir de 2025

SELECT *
FROM tb_produto
WHERE data_fabricacao >= "2025-01-01";

-- Produtos em ordem alfabética

SELECT *
FROM tb_produto
ORDER BY nome ASC;

-- JOIN com mais informações

SELECT
	tb_produto.nome AS Produto,
    tb_produto.preco AS Preço,
    tb_produto.marca AS Marca,
    tb_categoria.nome AS Categoria,
    tb_categoria.setor AS Setor
FROM tb_produto
INNER JOIN tb_categoria
ON tb_produto.id_categoria = tb_categoria.id_categoria;