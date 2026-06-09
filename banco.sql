CREATE DATABASE bd_dsapi;
USE bd_dsapi;

CREATE TABLE categorias (
    id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL
);

INSERT INTO categorias (nome) VALUES 
('Eletrônicos'),
('Vestuário'),
('Alimentos e Bebidas'),
('Livros'),
('Casa e Decoração');

CREATE TABLE cidades (
    id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(50) NOT NULL
);

INSERT INTO cidades (nome) VALUES 
('São Paulo'),
('Rio de Janeiro'),
('Belo Horizonte'),
('Porto Alegre'),
('Salvador');

CREATE TABLE produtos (
    id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    preco DOUBLE,
    quantidade DOUBLE,
    categoria_id INT
);

INSERT INTO produtos (nome, preco, quantidade, categoria_id) VALUES 
('Smartphone XYZ', 1999.90, 15.0, 1),      
('Notebook Pro', 4500.00, 8.0, 1),         
('Camiseta Algodão', 59.90, 50.0, 2),       
('Calça Jeans', 120.00, 30.0, 2),          
('Café Gourmet 500g', 32.50, 40.0, 3),     
('Livro de Node.js', 89.90, 12.0, 4),       
('Almofada Confort', 45.00, 25.0, 5);      

CREATE TABLE clientes (
    id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    altura DOUBLE,
    nascimento DATE,
    cidade_id INT,
    email VARCHAR(100) UNIQUE DEFAULT NULL,
    senha VARCHAR(255) DEFAULT NULL,
    papel ENUM('cliente', 'admin') DEFAULT 'cliente',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP 
);

INSERT INTO clientes (nome, altura, nascimento, cidade_id, email, senha, papel) VALUES 
('Ana Silva', 1.65, '1995-03-12', 1, 'ana.silva@email.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcg7b3XeKeUxWdeS86E36LrvWFm', 'cliente'),
('Carlos Souza', 1.82, '1988-11-25', 1, 'carlos.souza@email.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcg7b3XeKeUxWdeS86E36LrvWFm', 'cliente'),
('Beatriz Santos', 1.70, '2001-07-05', 2, 'beatriz.santos@email.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcg7b3XeKeUxWdeS86E36LrvWFm', 'cliente'),
('Diego Lima', 1.75, '1993-02-18', 3, 'diego.lima@email.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcg7b3XeKeUxWdeS86E36LrvWFm', 'cliente'),
('Fernanda Oliveira', 1.60, '1999-12-30', 4, 'fernanda.oliveira@email.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcg7b3XeKeUxWdeS86E36LrvWFm', 'cliente'),
('Gabriel Martins', 1.78, '1990-05-07', 1, 'gabriel.martins@email.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcg7b3XeKeUxWdeS86E36LrvWFm', 'cliente'),
('Helena Costa', 1.68, '1997-09-14', 2, 'helena.costa@email.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcg7b3XeKeUxWdeS86E36LrvWFm', 'cliente'),
('Igor Pereira', 1.85, '1986-01-22', 3, 'igor.pereira@email.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcg7b3XeKeUxWdeS86E36LrvWFm', 'cliente'),
('Júlia Rocha', 1.62, '2002-11-08', 4, 'julia.rocha@email.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcg7b3XeKeUxWdeS86E36LrvWFm', 'cliente'),
('Kevin Alves', 1.80, '1994-04-30', 1, 'kevin.alves@email.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcg7b3XeKeUxWdeS86E36LrvWFm', 'cliente'),
('Larissa Gomes', 1.67, '1998-06-19', 2, 'larissa.gomes@email.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcg7b3XeKeUxWdeS86E36LrvWFm', 'cliente'),
('Mateus Ribeiro', 1.79, '1991-08-11', 3, 'mateus.ribeiro@email.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcg7b3XeKeUxWdeS86E36LrvWFm', 'cliente'),
('Natália Ferreira', 1.64, '2000-02-28', 4, 'natalia.ferreira@email.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcg7b3XeKeUxWdeS86E36LrvWFm', 'cliente'),
('Otávio Silva', 1.83, '1989-10-15', 1, 'otavio.silva@email.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcg7b3XeKeUxWdeS86E36LrvWFm', 'cliente'),
('Patricia Mendes', 1.69, '1996-12-03', 2, 'patricia.mendes@email.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcg7b3XeKeUxWdeS86E36LrvWFm', 'cliente'),
('Quentin Santos', 1.76, '1992-07-25', 3, 'quentin.santos@email.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcg7b3XeKeUxWdeS86E36LrvWFm', 'cliente'),
('Roberta Dias', 1.61, '2003-05-17', 4, 'roberta.dias@email.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcg7b3XeKeUxWdeS86E36LrvWFm', 'cliente'),
('Samuel Costa', 1.81, '1987-09-09', 1, 'samuel.costa@email.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcg7b3XeKeUxWdeS86E36LrvWFm', 'cliente'),
('Tatiana Oliveira', 1.66, '1999-01-21', 2, 'tatiana.oliveira@email.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcg7b3XeKeUxWdeS86E36LrvWFm', 'cliente'),
('Ulisses Cardoso', 1.84, '1993-03-14', 3, 'ulisses.cardoso@email.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcg7b3XeKeUxWdeS86E36LrvWFm', 'cliente'),
('Admin User', 1.75, '1985-01-01', 1, 'admin@email.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcg7b3XeKeUxWdeS86E36LrvWFm', 'admin');

CREATE TABLE pedidos (
    id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    horario DATETIME,
    endereco VARCHAR(200),
    cliente_id INT
);

INSERT INTO pedidos (horario, endereco, cliente_id) VALUES 
('2026-06-01 10:30:00', 'Av. Paulista, 1000 - Apto 42', 1), 
('2026-06-01 14:15:00', 'Rua Copacabana, 500', 3),           
('2026-06-02 09:00:00', 'Av. Afonso Pena, 123', 4),          
('2026-06-02 11:20:00', 'Av. Paulista, 1000 - Apto 42', 1); 

CREATE TABLE pedidos_produtos (
    pedido_id INT,
    produto_id INT,
    preco DOUBLE,
    quantidade DOUBLE
);

INSERT INTO pedidos_produtos (pedido_id, produto_id, preco, quantidade) VALUES
(1, 1, 1999.90, 1.0), 
(1, 6, 89.90, 2.0),   
(2, 3, 59.90, 3.0),   
(2, 4, 120.00, 1.0),  
(3, 2, 4500.00, 1.0), 
(4, 5, 32.50, 4.0);   