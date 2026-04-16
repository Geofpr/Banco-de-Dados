CREATE DATABASE ArruMEI
USE arrumei

-- TABELA: usuario
-- Responsável pelo cadastro e autenticação do usuário

CREATE TABLE IF NOT EXISTS usuario (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    senha VARCHAR(255) NOT NULL,
    data_cadastro DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- TABELA: movimentacao_financeira
-- Guarda receitas e despesas do usuário

CREATE TABLE IF NOT EXISTS movimentacao_financeira (
    id_movimentacao INT AUTO_INCREMENT PRIMARY KEY,
    tipo_movimentacao ENUM('receita', 'despesa') NOT NULL,
    descricao VARCHAR(200) NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    data_movimentacao DATE NOT NULL,
    id_usuario INT NOT NULL,

    CONSTRAINT fk_movimentacao_usuario
        FOREIGN KEY (id_usuario)
        REFERENCES usuario(id_usuario)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- TABELA: compromisso
-- Guarda os compromissos da agenda do usuário

CREATE TABLE IF NOT EXISTS compromisso (
    id_compromisso INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(100) NOT NULL,
    descricao TEXT,
    data_compromisso DATE NOT NULL,
    hora_compromisso TIME,
    local VARCHAR(150),
    status ENUM('pendente', 'confirmado', 'cancelado', 'concluido') DEFAULT 'pendente',
    id_usuario INT NOT NULL,

    CONSTRAINT fk_compromisso_usuario
        FOREIGN KEY (id_usuario)
        REFERENCES usuario(id_usuario)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

