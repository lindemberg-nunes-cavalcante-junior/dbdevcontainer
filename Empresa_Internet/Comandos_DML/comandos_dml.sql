INSERT INTO Cliente (Nome, Cpf, Telefone, Email) VALUES
('Joao', '00000000000', '00000000000', 'joao@email.com'),
('Maria', '00000000002', '00000000000', 'maria@email.com'),
('Jose', '00000000003', '00000000000', 'jose@email.com'),
('Ana', '00000000004', '00000000000', 'ana@email.com'),
('Lucas', '00000000005', '00000000000', 'lucas@email.com');

INSERT INTO Plano (Valor, Nome, Velocidade, Descricao) VALUES
(79.90, 'Plano Basico', '100 Mbps', 'Plano residencial basico'),
(99.90, 'Plano Intermediario', '300 Mbps', 'Plano residencial intermediario'),
(129.90, 'Plano Avancado', '500 Mbps', 'Plano residencial avancado'),
(159.90, 'Plano Premium', '700 Mbps', 'Plano residencial premium'),
(199.90, 'Plano Empresarial', '1 Gbps', 'Plano para empresas');

INSERT INTO Maquinas (Tipo, Estado, Nome) VALUES
('Servidor', 'Ativo', 'Servidor Principal'),
('Roteador', 'Ativo', 'Roteador Central'),
('Switch', 'Ativo', 'Switch Principal'),
('Servidor', 'Inativo', 'Maquina de testes 4'),
('Roteador', 'Inativo', 'Maquina de testes 5');

INSERT INTO Departamento (Nome, Descricao, ID_Maquina) VALUES
('Administrativo', 'Departamento administrativo', 1),
('Tecnologia', 'Departamento de tecnologia', 2),
('Financeiro', 'Departamento financeiro', 3),
('Comercial', 'Departamento comercial', 1),
('Suporte', 'Departamento de suporte', 2);

INSERT INTO Empregado (Nome, Cargo, Cpf, Email, ID_Departamento) VALUES
('Carlos', 'Gerente', '00000000006', 'carlos@empresa.com', 1),
('Fernanda', 'Analista', '00000000007', 'fernanda@empresa.com', 2),
('Roberto', 'Contador', '00000000008', 'roberto@empresa.com', 3),
('Juliana', 'Vendedora', '00000000009', 'juliana@empresa.com', 4),
('Marcos', 'Tecnico', '00000000010', 'marcos@empresa.com', 5);

INSERT INTO Supervisao (ID_Empregado, ID_Supervirsor) VALUES
(2, 1),
(3, 1),
(4, 1),
(5, 2),
(3, 2);

INSERT INTO Contrato (Inicio_dt, Fim_dt, Situacao, ID_Cliente, ID_Plano, ID_Empregado) VALUES
('2026-01-01 08:00:00', '2027-01-01 08:00:00', TRUE, 1, 1, 1),
('2026-02-01 08:00:00', '2027-02-01 08:00:00', TRUE, 2, 2, 2),
('2026-03-01 08:00:00', '2027-03-01 08:00:00', FALSE, 3, 3, 3),
('2026-04-01 08:00:00', '2027-04-01 08:00:00', TRUE, 1, 2, 4),
('2026-05-01 08:00:00', '2027-05-01 08:00:00', FALSE, 3, 1, 5);

INSERT INTO Pagamento (ID_Contrato, Valor, forma_pagamento, Situacao, dt_pagamento) VALUES
(1, 79.90, 'Cartao de credito', TRUE, '2026-01-05 10:00:00'),
(2, 99.90, 'Pix', TRUE, '2026-02-05 10:00:00'),
(3, 129.90, 'Boleto', FALSE, '2026-03-05 10:00:00'),
(4, 99.90, 'Pix', TRUE, '2026-04-05 10:00:00'),
(5, 79.90, 'Cartao de débito', FALSE, '2026-05-05 10:00:00');
