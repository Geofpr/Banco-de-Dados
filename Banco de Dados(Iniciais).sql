create DATABASE bd_Geo
USE bd_Geo;

-- TABELA CLIENTES
CREATE TABLE clientes (
    id INT AUTO_INCREMENT PRIMARY KEY,   -- id do cliente
    nome VARCHAR(100) NOT NULL,          -- nome
    idade INT,                           -- idade
    cidade VARCHAR(100) NOT NULL         -- cidade
);

-- TABELA FORNECEDORES
CREATE TABLE fornecedores (
    id INT AUTO_INCREMENT PRIMARY KEY,   -- id do fornecedor
    nome VARCHAR(100) NOT NULL,          -- nome
    cidade VARCHAR(100) NOT NULL         -- cidade
);

-- TABELA FUNCIONARIOS
CREATE TABLE funcionarios (
    id INT AUTO_INCREMENT PRIMARY KEY,   -- id do funcionario
    nome VARCHAR(100) NOT NULL,          -- nome
    salario DECIMAL(10,2) NOT NULL       -- salario
);

-- TABELA PEDIDOS
CREATE TABLE pedidos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    cliente_id INT NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (cliente_id) REFERENCES clientes(id)
);

-- INSERTS
INSERT INTO clientes (nome, idade, cidade) VALUES
('Alice', 25, 'São Paulo'),
('Bruno', 34, 'Rio de Janeiro'),
('Carla', 25, 'Belo Horizonte'),
('Diego', 40, 'Pernambuco'),
('Eduarda', 40, 'Belo Horizonte');

INSERT INTO fornecedores (nome, cidade) VALUES
('FORNECEDOR A', 'São Paulo'),
('FORNECEDOR B', 'São Paulo'),
('FORNECEDOR C', 'Pernambuco');

INSERT INTO funcionarios (nome, salario) VALUES
('Lucas', 3000.00),
('João', 5000.00),
('Amelia', 5000.00),
('Luisa', 3000.00);

INSERT INTO pedidos (cliente_id, valor) VALUES
(1, 200.00),
(2, 500.00),
(3, 200.00),
(4, 400.00),
(5, 100.00);

-- SELECTS (CONSULTAS)
SELECT * FROM fornecedores; -- Ver tudo da tabela fornecedores

SELECT nome, idade FROM clientes WHERE cidade = 'São Paulo'; -- clientes que moram em São Paulo

SELECT nome, idade FROM clientes WHERE idade > 30; -- clientes com mais de 30 anos

SELECT nome FROM clientes WHERE cidade = 'São Paulo' AND idade < 30; -- clientes de SP com menos de 30

SELECT nome, idade FROM clientes ORDER BY idade ASC; -- do menor para o maior

SELECT nome, idade FROM clientes ORDER BY idade DESC; -- do maior para o menor

SELECT nome, idade FROM clientes WHERE cidade = 'São Paulo' OR cidade = 'Belo Horizonte'; -- SP ou BH

SELECT nome FROM fornecedores LIMIT 2; -- só 2 fornecedores

SELECT DISTINCT cidade FROM fornecedores; -- cidades sem repetir


