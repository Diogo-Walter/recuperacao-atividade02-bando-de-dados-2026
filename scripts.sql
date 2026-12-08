CREATE TABLE cliente (
id_cliente SERIAL PRIMARY KEY,
nome VARCHAR(100) NOT NULL,
idade VARCHAR(100) NOT NULL
);

CREATE TABLE perfil (
id_perfil SERIAL PRIMARY KEY,
localização VARCHAR(100) NOT NULL,
e_mail VARCHAR(100) NOT NULL,
id_cliente INT NOT NULL REFERENCES cliente(id_cliente)
);

CREATE TABLE categoria (
id_categoria SERIAL PRIMARY KEY,
eletrônicos VARCHAR(100),
acessórios VARCHAR(100),
roupas VARCHAR(100)
);

CREATE TABLE produto (
id_produto SERIAL PRIMARY KEY,
preço VARCHAR(100) NOT NULL,
qtd VARCHAR(100) NOT NULL,
id_categoria INT NOT NULL REFERENCES categoria(id_categoria),
id_pedidos_produtos INT NOT NULL REFERENCES pedidos_produtos(id_pedidos_produtos)
);

CREATE TABLE pagamento (
id_pagamento SERIAL PRIMARY KEY,
qual_forma_de_pagamento VARCHAR(50) NOT NULL,
valor VARCHAR(100) NOT NULL,
id_pedido INT NOT NULL REFERENCES pedido(id_pedido)
);

CREATE TABLE pedido (
id_pedido SERIAL PRIMARY KEY,
produto VARCHAR(100) NOT NULL,
localização VARCHAR(100) NOT NULL,
id_cliente INT NOT NULL REFERENCES cliente(id_cliente),
id_pedidos_produtos INT NOT NULL REFERENCES pedidos_produtos(id_pedidos_produtos)
);

CREATE TABLE pedidos_produtos (
id_pedidos_produtos SERIAL PRIMARY KEY,
produto VARCHAR(100) NOT NULL,
pedido VARCHAR(100) NOT NULL
);

SELECT * FROM pedido