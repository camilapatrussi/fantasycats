
CREATE DATABASE fantasy_cats;

USE fantasy_cats;

CREATE TABLE cliente (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    telefone VARCHAR(20),
    email VARCHAR(100),
    cidade VARCHAR(100),
    estado VARCHAR(2),
    endereco VARCHAR(150),
    data_cadastro DATE,

    CONSTRAINT uk_cliente_email UNIQUE (email)
);

CREATE TABLE categoria (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    descricao VARCHAR(255),

    CONSTRAINT uk_categoria_nome UNIQUE (nome)
);

CREATE TABLE marca (
    id_marca INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    descricao VARCHAR(255),

    CONSTRAINT uk_marca_nome UNIQUE (nome)
);

CREATE TABLE produto (
    id_produto INT AUTO_INCREMENT PRIMARY KEY,
    id_categoria INT,
    id_marca INT,
    nome VARCHAR(100) NOT NULL,
    descricao VARCHAR(255),
    preco_unitario DECIMAL(10,2),
    estoque INT,
    status_produto VARCHAR(30),
    data_cadastro DATE,

    FOREIGN KEY (id_categoria) REFERENCES categoria(id_categoria),
    FOREIGN KEY (id_marca) REFERENCES marca(id_marca)
);

CREATE TABLE pedido (
    id_pedido INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT,
    data_pedido DATETIME,
    valor_total DECIMAL(10,2),
    taxa_entrega DECIMAL(10,2),
    endereco_entrega VARCHAR(150),
    status_pedido VARCHAR(30),
    observacao VARCHAR(255),

    FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente)
);

CREATE TABLE item_pedido (
    id_item INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido INT,
    id_produto INT,
    quantidade INT,
    preco_unitario DECIMAL(10,2),
    subtotal DECIMAL(10,2),

    FOREIGN KEY (id_pedido) REFERENCES pedido(id_pedido),
    FOREIGN KEY (id_produto) REFERENCES produto(id_produto)
);

CREATE TABLE venda (
    id_venda INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido INT UNIQUE,
    data_venda DATETIME,
    valor_total DECIMAL(10,2),
    forma_pagamento VARCHAR(50),
    status_venda VARCHAR(30),

    FOREIGN KEY (id_pedido) REFERENCES pedido(id_pedido)
);

USE fantasy_cats;

INSERT INTO categoria (id_categoria, nome, descricao) VALUES
(1, "Cookies", "Cookies artesanais variados"),
(2, "Brownies", "Brownies de chocolate especiais"),
(3, "Donuts", "Donuts tradicionais e decorados"),
(4, "Macarons", "Macarons delicados e temáticos"),
(5, "Biscoitos", "Biscoitos decorados artesanais"),
(6, "Cupcakes", "Cupcakes temáticos decorados"),
(7, "Cheesecakes", "Fatias e bolos de cheesecake cremosos"),
(8, "Bento Cake", "Bolinhos personalizados"),
(9, "Bolos", "Fatias de bolo e bolos recheados"),
(10, "Tortas Doces", "Tortas recheadas e fatias"),
(11, "Fondue", "Fondue de chocolate especial"),
(12, "Salgados", "Tortas salgadas e lanches"),
(13, "Cafés", "Cafés especiais e bebidas à base de café"),
(14, "Sucos", "Sucos naturais e refrescantes"),
(15, "Refrigerantes", "Refrigerantes em lata");

INSERT INTO marca (id_marca, nome, descricao) VALUES
(1, "Fantasy Cats", "Produtos da própria cafeteria temática");

INSERT INTO produto
(id_categoria, id_marca, nome, descricao, preco_unitario, estoque, status_produto, data_cadastro)
VALUES
(1, 1, "Cookie de Chocolate", "Cookie artesanal com gotas de chocolate.", 6.00, 20, "Disponível", "2026-12-02"),
(1, 1, "Cookie Red Velvet", "Cookie red velvet com massa macia.", 7.00, 20, "Disponível", "2026-12-02"),
(1, 1, "Cookie Tradicional", "Clássico para qualquer momento.", 5.00, 20, "Disponível", "2026-12-02"),
(2, 1, "Brownie de Coração", "Brownie de chocolate feito com carinho.", 9.00, 15, "Disponível", "2026-12-02"),
(3, 1, "Donuts de Chocolate", "Donuts cobertos com chocolate.", 8.00, 20, "Disponível", "2026-12-02"),
(3, 1, "Donuts Decorado", "Uma opção doce e divertida.", 9.00, 15, "Disponível", "2026-12-02"),
(4, 1, "Macaron de Gatinho", "Pequeno, delicado e encantador.", 6.00, 25, "Disponível", "2026-12-02"),
(5, 1, "Biscoito de Gatinho", "Biscoitinhos temáticos da casa.", 5.00, 30, "Disponível", "2026-12-02"),
(6, 1, "Cupcake de Gatinho", "Um cupcake inspirado nos nossos gatinhos.", 8.00, 15, "Disponível", "2026-12-02"),
(6, 1, "Cupcake Especial", "Mais uma fofura da Fantasy Cats.", 10.00, 10, "Disponível", "2026-12-02"),
(7, 1, "Cheesecake", "Uma sobremesa cremosa e deliciosa.", 12.00, 10, "Disponível", "2026-12-02"),
(8, 1, "Bento Cake", "Bolinho personalizado, feito por encomenda.", 32.00, 5, "Disponível", "2026-12-02"),
(9, 1, "Fatia de Bolo", "Uma fatia para adoçar seu dia.", 10.00, 15, "Disponível", "2026-12-02"),
(10, 1, "Torta Holandesa", "Uma sobremesa cremosa e irresistível.", 12.00, 12, "Disponível", "2026-12-02"),
(10, 1, "Torta Doce", "Uma deliciosa opção para acompanhar seu café.", 11.00, 10, "Disponível", "2026-12-02"),
(10, 1, "Fatia de Torta", "Uma porção especial da nossa torta.", 10.00, 12, "Disponível", "2026-12-02"),
(10, 1, "Croissant Doce", "Massa leve com um toque adocicado.", 9.00, 15, "Disponível", "2026-12-02"),
(10, 1, "Croissant Doce Especial", "Massa leve com um toque adocicado.", 9.00, 12, "Disponível", "2026-12-02"),
(11, 1, "Fondue de Brownie", "Uma combinação especial de chocolate.", 18.00, 10, "Disponível", "2026-12-02"),
(12, 1, "Torta de Frango", "Uma opção salgada e deliciosa.", 10.00, 12, "Disponível", "2026-12-02"),
(12, 1, "Croissant Salgado", "Uma opção saborosa para sua pausa.", 10.00, 15, "Disponível", "2026-12-02"),
(12, 1, "Croissant Especial", "Uma delícia para acompanhar seu café.", 13.00, 10, "Disponível", "2026-12-02"),
(13, 1, "Ca-purr-ccino", "Um cappuccino cremoso e especial.", 9.00, 20, "Disponível", "2026-12-02"),
(13, 1, "A-purr-gato", "Uma combinação deliciosa de café e leite.", 10.00, 15, "Disponível", "2026-12-02"),
(13, 1, "Cara-Meow Latte", "Latte com um toque especial de caramelo.", 11.00, 15, "Disponível", "2026-12-02"),
(13, 1, "Latte Meow-chiatto", "Leite cremoso com café espresso.", 9.00, 20, "Disponível", "2026-12-02"),
(13, 1, "Cold Mew", "Uma bebida gelada para refrescar seu dia.", 10.00, 15, "Disponível", "2026-12-02"),
(13, 1, "Double E-purr-esso", "Espresso intenso em dose dupla.", 7.00, 25, "Disponível", "2026-12-02"),
(13, 1, "De-cat-f", "Uma opção de café descafeinado.", 6.00, 20, "Disponível", "2026-12-02"),
(13, 1, "A-Meow-ricano", "Café americano para qualquer momento.", 6.00, 20, "Disponível", "2026-12-02"),
(13, 1, "Meow-fee To-Go", "Seu café favorito para levar.", 8.00, 20, "Disponível", "2026-12-02"),
(13, 1, "Irish Meow-fee", "Café especial com toque de chocolate e creme, sem álcool.", 12.00, 10, "Disponível", "2026-12-02"),
(13, 1, "Meow-cha", "Uma mistura deliciosa de café e chocolate.", 10.00, 15, "Disponível", "2026-12-02"),
(13, 1, "Mocha Meow", "Café com chocolate e leite cremoso.", 11.00, 15, "Disponível", "2026-12-02"),
(14, 1, "Suco de Laranja", "Suco refrescante de laranja.", 8.00, 20, "Disponível", "2026-12-02"),
(14, 1, "Suco de Morango", "Suco doce e refrescante de morango.", 8.00, 20, "Disponível", "2026-12-02"),
(14, 1, "Suco de Maracujá", "Suco natural de maracujá.", 8.00, 20, "Disponível", "2026-12-02"),
(14, 1, "Suco de Limão", "Uma bebida leve e refrescante.", 7.00, 20, "Disponível", "2026-12-02"),
(15, 1, "Coca-Cola", "Lata de 350 ml.", 6.00, 30, "Disponível", "2026-12-02"),
(15, 1, "Guaraná", "Lata de 350 ml.", 6.00, 30, "Disponível", "2026-12-02"),
(15, 1, "Fanta Laranja", "Lata de 350 ml.", 6.00, 30, "Disponível", "2026-12-02"),
(15, 1, "Sprite", "Lata de 350 ml.", 6.00, 30, "Disponível", "2026-12-02");
