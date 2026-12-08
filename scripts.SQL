CREATE TABLE Lojaa(
	id_produto SERIAL PRIMARY KEY,
	categoria VARCHAR(100),
	pagamento FLOAT
);

CREATE TABLE clientee (
	id_pedido SERIAL PRIMARY KEY,
	 cliente VARCHAR (100),
	perfil_cliente VARCHAR(100) NOT NULL
);

ALTER TABLE Lojaa ADD COLUMN id_pedido INT;
ALTER TABLE Lojaa ADD CONSTRAINT fk_Lojaa_clientee FOREIGN KEY (id_pedido) REFERENCES clientee(id_pedido);