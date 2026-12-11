DROP TABLE ordem;
DROP TABLE veiculos;
DROP TABLE cliente;
CREATE TABLE cliente(
  id_cliente SERIAL PRIMARY KEY,
  nome VARCHAR(100) NOT NULL,
  email VARCHAR(100) NOT NULL,
  idade DATE NOT NULL,
  telefone VARCHAR(20),
  cpf_cnpj VARCHAR(14)


);
INSERT INTO cliente (nome, email, idade, telefone, cpf_cnpj) VALUES 
('resenhudo', 'resenhudo@thechoice.com', '06/07/2067', '99967-6677', '9678430001-69');
SELECT * FROM cliente;

CREATE TABLE veiculos(
  id_veiculos SERIAL PRIMARY KEY,
  nome VARCHAR(100) NOT NULL,
  modelo VARCHAR(100) NOT NULL,
  marca VARCHAR(50) NOT NULL,
  ano_fabri INT NOT NULL

);

INSERT INTO veiculos (nome, modelo, marca, ano_fabri) VALUES
('opala', 'hat', 'chevrollet', '1980');

SELECT * FROM veiculos;

CREATE TABLE ordem(
  id_ordem SERIAL PRIMARY KEY,
  id_veiculo INT,
  abertura DATE,
  fechamento DATE,
  problema VARCHAR(500),
  diagnostico VARCHAR(500),
  valor_total DECIMAL(10, 2)
);


INSERT INTO ordem (problema, diagnostico) VALUES
('CAMBIO DERRETIDO', 'TROCA DE CAMBIO');
SELECT * FROM ordem LIMIT 100;


CREATE TABLE pecas(
  id_pecas SERIAL PRIMARY KEY,
  nome VARCHAR(100),
  modelo VARCHAR(100),
  tamanho DECIMAL(10, 2)

);

INSERT INTO pecas (nome, modelo, tamanho) values
('FREIO DIANTEIRO CELTA', 'CELTA 2010', 10.9);

SELECT * FROM pecas;
