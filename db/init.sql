CREATE UNLOGGED TABLE clientes (
    id integer PRIMARY KEY,
    limite integer NOT NULL,
    saldo integer NOT NULL DEFAULT 0
);

CREATE UNLOGGED TABLE transacoes (
    id bigserial PRIMARY KEY,
    cliente_id integer NOT NULL REFERENCES clientes(id),
    valor integer NOT NULL,
    tipo char(1) NOT NULL,
    descricao varchar(10) NOT NULL,
    realizada_em timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX transacoes_cliente_realizada_idx
    ON transacoes (cliente_id, realizada_em DESC);

INSERT INTO clientes (id, limite, saldo) VALUES
    (1, 100000, 0),
    (2, 80000, 0),
    (3, 1000000, 0),
    (4, 10000000, 0),
    (5, 500000, 0);

