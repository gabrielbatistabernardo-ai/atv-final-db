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
('resenhudo', 'resenhudo@thechoice.com', '2067-07-06', '99967-6677', '9678430001-69'),
('José Elias de Paula', 'jose-depaula83@phocus.com.br', '2067-12-06', '99987-6677', '363.134.152-05'),
('Murilo Oliver Oliver Lopes', 'murilo_lopes@torah.com.br', '2067-07-06', '99967-6677', '9678430002-70'),
('Elza Lara Aurora Duarte', 'elza.lara.duarte@sha.com.br', '2067-07-03', '49967-6677', '9333001-69'),
('Gabrielly Louise Milena Fernandes', 'gabrielly-fernandes75@julianacaran.com.br', '2067-07-01', '89967-6677', '9614430001-69'),
('Rosa Francisca Vieira', 'rosa-vieira80@sent.com', '2067-07-02', '12967-6677', '9678980001-69'),
('Aparecida Sebastiana Novaes', 'aparecida-novaes84@salvagninigroup.com', '2067-07-03', '40967-6677', '96710201-69');

SELECT * FROM cliente;

CREATE TABLE veiculos(
  id_veiculos SERIAL PRIMARY KEY,
  nome VARCHAR(100) NOT NULL,
  modelo VARCHAR(100) NOT NULL,
  marca VARCHAR(50) NOT NULL,
  ano_fabri INT NOT NULL

);

INSERT INTO veiculos (nome, modelo, marca, ano_fabri) VALUES
('opala', 'hat', 'chevrollet', '1980'),
('peida fogo', 'Rapide S 6.0 V12 550cv', 'ASTON MARTIN', '2014'),
('malvadinha', 'Mystique GS 2.5 V6 Mec.', 'Mercury', '1995'),
('zépelintrinha', 'Buggy VII/VII BIG', 'Bugre', '2008');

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
