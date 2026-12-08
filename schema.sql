CREATE DATABASE ecommerce_db;
USE ecommerce_db;

CREATE TABLE Cliente (
  id_cliente INT PRIMARY KEY AUTO_INCREMENT,
  nome VARCHAR(100) NOT NULL,
  email VARCHAR(100) UNIQUE NOT NULL,
  tipo_cliente ENUM('PF','PJ') NOT NULL
);

CREATE TABLE Pessoa_Fisica (
  id_cliente INT PRIMARY KEY,
  cpf VARCHAR(14) UNIQUE NOT NULL,
  data_nascimento DATE,
  FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente) ON DELETE CASCADE
);

CREATE TABLE Pessoa_Juridica (
  id_cliente INT PRIMARY KEY,
  cnpj VARCHAR(18) UNIQUE NOT NULL,
  razao_social VARCHAR(150) NOT NULL,
  FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente) ON DELETE CASCADE
);

CREATE TABLE Forma_Pagamento (
  id_pagamento INT PRIMARY KEY AUTO_INCREMENT,
  tipo VARCHAR(50) NOT NULL
);

CREATE TABLE Cliente_Pagamento (
  id_cliente INT,
  id_pagamento INT,
  principal BOOLEAN DEFAULT FALSE,
  ativo BOOLEAN DEFAULT TRUE,
  PRIMARY KEY (id_cliente, id_pagamento),
  FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente),
  FOREIGN KEY (id_pagamento) REFERENCES Forma_Pagamento(id_pagamento)
);

CREATE TABLE Pedido (
  id_pedido INT PRIMARY KEY AUTO_INCREMENT,
  id_cliente INT,
  data_pedido DATE,
  FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente)
);

CREATE TABLE Entrega (
  id_entrega INT PRIMARY KEY AUTO_INCREMENT,
  id_pedido INT UNIQUE,
  codigo_rastreio VARCHAR(30) UNIQUE NOT NULL,
  status_atual VARCHAR(30),
  FOREIGN KEY (id_pedido) REFERENCES Pedido(id_pedido)
);

CREATE TABLE Status_Entrega (
  id_status INT PRIMARY KEY AUTO_INCREMENT,
  id_entrega INT,
  status VARCHAR(30),
  data_hora DATETIME,
  observacao VARCHAR(200),
  FOREIGN KEY (id_entrega) REFERENCES Entrega(id_entrega)
);
