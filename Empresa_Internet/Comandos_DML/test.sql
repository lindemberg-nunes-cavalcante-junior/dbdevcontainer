SELECT * FROM Cliente;

SELECT * FROM Plano;

SELECT * FROM Maquinas;

SELECT * FROM Departamento;

SELECT * FROM Empregado;

SELECT * FROM Supervisao;

SELECT * FROM Contrato;

SELECT * FROM Pagamento;

DROP TABLE IF EXISTS
    Pagamento,
    Contrato,
    Supervisao,
    Empregado,
    Departamento,
    Maquinas,
    Plano,
    Cliente
CASCADE;