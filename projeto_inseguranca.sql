CREATE DATABASE IF NOT EXISTS projeto_inseguranca;
USE projeto_inseguranca;

CREATE TABLE regiao (
    id_regiao INT PRIMARY KEY AUTO_INCREMENT,
    numero_habitantes INT,
    indice_desenvolvimento_local DECIMAL(5,2),
    numero_equipamentos_publicos INT,
    nome_regiao VARCHAR(100)
);

CREATE TABLE usuario (
    id_usuario INT PRIMARY KEY AUTO_INCREMENT,
    nome_usuario VARCHAR(100),
    email VARCHAR(100),
    senha VARCHAR(100),
    ativo INT,
    ultimo_login DATETIME,
    perfil VARCHAR(50)
);

CREATE TABLE levantamento (
    id_data_levantamento INT PRIMARY KEY AUTO_INCREMENT,
    data DATE,
    responsavel VARCHAR(100),
    numero_equipamentos_publicos INT,
    metodo VARCHAR(100),
    id_usuario INT,
    FOREIGN KEY (id_usuario) REFERENCES usuario(id_usuario)
);

CREATE TABLE domicilio (
    id_domicilio INT PRIMARY KEY AUTO_INCREMENT,
    tipo_domicilio VARCHAR(50),
    numero_comodos INT,
    situacao_ocupacao VARCHAR(100),
    renda_total_domiciliar DECIMAL(10,2),
    id_regiao INT,
    id_data_levantamento INT,
    FOREIGN KEY (id_regiao) REFERENCES regiao(id_regiao),
    FOREIGN KEY (id_data_levantamento) REFERENCES levantamento(id_data_levantamento)
);

CREATE TABLE indice_inseguranca (
    id_indice_inseguranca INT PRIMARY KEY AUTO_INCREMENT,
    pontuacao DECIMAL(5,2),
    escala_usada VARCHAR(100),
    observacoes VARCHAR(200),
    classificacao VARCHAR(100),
    id_data_levantamento INT,
    FOREIGN KEY (id_data_levantamento) REFERENCES levantamento(id_data_levantamento)
);

CREATE TABLE familia (
    id_familia INT PRIMARY KEY AUTO_INCREMENT,
    situacao_inseguranca_alimentar VARCHAR(100),
    recebe_beneficio INT,
    chefe_familia VARCHAR(100),
    id_domicilio INT,
    id_indice_inseguranca INT,
    FOREIGN KEY (id_domicilio) REFERENCES domicilio(id_domicilio),
    FOREIGN KEY (id_indice_inseguranca) REFERENCES indice_inseguranca(id_indice_inseguranca)
);

CREATE TABLE pessoa (
    id_pessoa INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100),
    data_nascimento DATE,
    sexo VARCHAR(20),
    emprego VARCHAR(100),
    nivel_escolaridade VARCHAR(100),
    renda_individual DECIMAL(10,2),
    parentesco_na_familia VARCHAR(50),
    PDC INT,
    id_familia INT,
    FOREIGN KEY (id_familia) REFERENCES familia(id_familia)
);

CREATE TABLE instituicao (
    id_instituicao INT PRIMARY KEY AUTO_INCREMENT,
    area_atuacao VARCHAR(100),
    nome_instituicao VARCHAR(100),
    responsavel_instituicao VARCHAR(100),
    tipo_instituicao VARCHAR(50),
    endereco VARCHAR(200),
    contato VARCHAR(100)
);

CREATE TABLE programa_social (
    id_programa_social INT PRIMARY KEY AUTO_INCREMENT,
    nome_programa VARCHAR(100),
    orgao_responsavel VARCHAR(100),
    tipo VARCHAR(50),
    publico_alvo VARCHAR(100),
    id_instituicao INT,
    FOREIGN KEY (id_instituicao) REFERENCES instituicao(id_instituicao)
);

CREATE TABLE beneficio (
    id_beneficio INT PRIMARY KEY AUTO_INCREMENT,
    tipo_beneficio VARCHAR(100),
    valor_estimado DECIMAL(10,2),
    periodicidade VARCHAR(50),
    data_recebimento DATE,
    id_familia INT,
    id_programa_social INT,
    FOREIGN KEY (id_familia) REFERENCES familia(id_familia),
    FOREIGN KEY (id_programa_social) REFERENCES programa_social(id_programa_social)
);

INSERT INTO usuario (nome_usuario, email, senha, ativo) 
VALUES ('Lucas', 'lucas@email.com', '123', 1);

INSERT INTO regiao (numero_habitantes, nome_regiao) 
VALUES (500000, 'Ceilandia');

INSERT INTO levantamento (data, responsavel, id_usuario) 
VALUES ('2025-01-10', 'Equipe 1', 1);

INSERT INTO domicilio (tipo_domicilio, numero_comodos, id_regiao, id_data_levantamento)
VALUES ('Casa', 4, 1, 1);

INSERT INTO familia (situacao_inseguranca_alimentar, recebe_beneficio, chefe_familia, id_domicilio)
VALUES ('Moderada', 1, 'Maria Silva', 1);