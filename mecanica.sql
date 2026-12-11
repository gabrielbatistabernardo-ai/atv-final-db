DROP TABLE pecas;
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
  ano_fabri INT NOT NULL,
  fk_cliente INT NOT NULL,
  CONSTRAINT fk_veiculo_cliente FOREIGN KEY (fk_cliente) REFERENCES cliente(id_cliente)

);

INSERT INTO veiculos (nome, modelo, marca, ano_fabri) VALUES
('opala', 'hat', 'chevrollet', '1980'),
('peida fogo', 'Rapide S 6.0 V12 550cv', 'ASTON MARTIN', '2014'),
('malvadinha', 'Mystique GS 2.5 V6 Mec.', 'Mercury', '1995'),
('zépelintrinha', 'Buggy VII/VII BIG', 'Bugre', '2008');

SELECT * FROM veiculos;


CREATE TABLE ordem(
  id_ordem SERIAL PRIMARY KEY,
  id_veiculo INT NOT NULL,
  abertura DATE NOT NULL,
  fechamento DATE NOT NULL,
  problema VARCHAR(500) NOT NULL,
  diagnostico VARCHAR(500),
  valor_total NUMERIC(10, 2),
  CONSTRAINT fk_ordem_veiculo FOREIGN KEY (id_veiculo) REFERENCES veiculos(id_veiculos)
);

INSERT INTO ordem (id_veiculo, abertura, fechamento, problema, diagnostico, valor_total) VALUES
(1, '2067-08-10', '2067-08-12', 'VAZAMENTO DE OLEO NO CARTER', 'TROCA DE JUNTA E FILTRO DE OLEO', 320.50),
(2, '2067-08-15', '2067-08-20', 'FALHA NA IGNICAO EM ALTA ROTACAO', 'SUBSTITUICAO DAS VELAS IRIDIUM', 1850.00),
(3, '2067-09-01', '2067-09-03', 'BARULHO METALICO NO MOTOR', 'TROCA DA CORREIA DENTADA E TENSOR', 640.80),
(4, '2067-09-05', '2067-09-06', 'SUSPENSAO TRASEIRA BATENDO', 'TROCA DO PAR DE AMORTECEDORES', 490.00),
(1, '2067-10-12', '2067-10-13', 'FREIO ASSOBIANDO E BAIXO', 'TROCA DE PASTILHAS E SANGRIA', 215.40),
(2, '2067-11-02', '2067-11-10', 'SUPERAQUECIMENTO NO TRANSITO', 'LIMPEZA DO SISTEMA E VALVULA TERMOSTATICA', 980.25),
(3, '2067-11-18', '2067-11-19', 'CARRO ENGASGANDO AO ACELERAR', 'LIMPEZA DE BICOS E BOMBA DE COMBUSTIVEL', 410.00),
(4, '2067-12-01', '2067-12-09', 'ELETRICA DO PAINEL APAGANDO', 'EM ANALISE PELO ELETRICISTA', 10.00);

SELECT * FROM ordem;




CREATE TABLE pecas(
  id_pecas SERIAL PRIMARY KEY,
  nome VARCHAR(100),
  modelo VARCHAR(100),
  tamanho DECIMAL(10, 2)

);

INSERT INTO pecas (nome, modelo, tamanho) VALUES
('FREIO DIANTEIRO CELTA', 'CELTA 2010', 10.9),
('FILTRO DE OLEO MOTOR', 'OPALA 1980', 12.5),
('VELA DE IGNICAO IRIDIUM', 'ASTON MARTIN RAPIDE', 2.4),
('CORREIA DENTADA', 'MERCURY MYSTIQUE', 115.0),
('AMORTECEDOR TRASEIRO', 'BUGGY BUGRE VII', 45.8),
('PASTILHA DE FREIO CERAMICA', 'GOL G5 2012', 14.2),
('DISCO DE FREIO VENTILADO', 'CIVIC 2018', 28.0),
('RADIADOR DE AGUA', 'CORSA 2005', 52.3),
('BOMBA DE COMBUSTIVEL', 'UNO MILLE 2008', 18.7),
('PALHETA LIMPADOR PARABRISA', 'ONIX 2020', 60.0);

SELECT * FROM pecas;


SELECT 
    c.id_cliente, 
    c.nome AS cliente, 
    v.marca, 
    o.valor_total
FROM ordem o
INNER JOIN veiculos v ON v.id_veiculos = o.id_veiculo
INNER JOIN cliente c ON c.id_cliente = v.fk_cliente
ORDER BY o.valor_total ASC;

