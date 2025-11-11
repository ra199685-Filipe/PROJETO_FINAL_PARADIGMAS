
CREATE TABLE clientes (
    cpf VARCHAR(11) PRIMARY KEY,
    nome TEXT NOT NULL,
    endereco TEXT NOT NULL
);

CREATE TABLE contas (
    numero_conta SERIAL PRIMARY KEY,
    cliente VARCHAR(11) NOT NULL REFERENCES clientes(cpf)
);

CREATE TABLE contas_corrente (
    digito SERIAL PRIMARY KEY,
	conta INTEGER REFERENCES contas(numero_conta),
	saldo NUMERIC(15,2) DEFAULT 0,
    taxa_manutencao NUMERIC(15,2) DEFAULT 10
);
SELECT pg_get_serial_sequence('contas_corrente', 'digito');
ALTER SEQUENCE public.contas_corrente_digito_seq RESTART WITH 1000;

CREATE TABLE contas_poupanca (
    digito SERIAL PRIMARY KEY,
	conta INTEGER REFERENCES contas(numero_conta),
	saldo NUMERIC(15,2) DEFAULT 0,
    taxa_rendimento NUMERIC(15,2) DEFAULT 0.5
);
SELECT pg_get_serial_sequence('contas_poupanca', 'digito');
ALTER SEQUENCE public.contas_poupanca_digito_seq RESTART WITH 2000;

INSERT INTO clientes (cpf, nome, endereco) VALUES
('11111111111', 'Ana Souza', 'Rua das Flores, 100'),
('22222222222', 'Bruno Lima', 'Av. Central, 45'),
('33333333333', 'Carla Mendes', 'Rua das Palmeiras, 78'),
('44444444444', 'Diego Santos', 'Rua A, 22'),
('55555555555', 'Eduarda Alves', 'Rua B, 90'),
('66666666666', 'Felipe Rocha', 'Rua C, 120'),
('77777777777', 'Gabriela Dias', 'Av. Paulista, 1500'),
('88888888888', 'Henrique Castro', 'Rua do Sol, 12'),
('99999999999', 'Isabela Martins', 'Rua Azul, 7'),
('10101010101', 'João Pereira', 'Rua Verde, 56');

INSERT INTO contas (cliente) VALUES
('11111111111'),
('22222222222'),
('33333333333'),
('44444444444'),
('55555555555'),
('66666666666'),
('77777777777'),
('88888888888'),
('99999999999'),
('10101010101');

INSERT INTO contas_corrente (conta, saldo, taxa_manutencao) VALUES
(1, 1500.00, 10.00),
(2, 2500.50, 12.00),
(3, 100.75, 8.00),
(4, 3000.00, 15.00),
(5, 800.00, 10.00),
(6, 4200.30, 11.00),
(7, 50.00, 5.00),
(8, 1200.00, 10.00),
(9, 700.00, 9.00),
(10, 10000.00, 20.00);

INSERT INTO contas_poupanca (conta, saldo, taxa_rendimento) VALUES
(1, 5000.00, 0.6),
(2, 2500.00, 0.5),
(3, 750.00, 0.4),
(4, 10000.00, 0.7),
(5, 1800.00, 0.5),
(6, 600.00, 0.45),
(7, 300.00, 0.55),
(8, 2000.00, 0.6),
(9, 1500.00, 0.5),
(10, 9000.00, 0.65);

