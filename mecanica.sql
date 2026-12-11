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

