SELECT
    Cliente.Nome,
    Contrato.ID_Contrato,
    Contrato.Inicio_dt,
    Contrato.Fim_dt
FROM Cliente
INNER JOIN Contrato
    ON Cliente.ID_Cliente = Contrato.ID_Cliente;

SELECT
    Cliente.Nome AS Cliente,
    Plano.Nome AS Plano,
    Plano.Valor
FROM Contrato
INNER JOIN Cliente
    ON Contrato.ID_Cliente = Cliente.ID_Cliente
INNER JOIN Plano
    ON Contrato.ID_Plano = Plano.Id_Plano;



    SELECT
    Cliente.Nome,
    Contrato.ID_Contrato,
    Contrato.Situacao
FROM Cliente
LEFT OUTER JOIN Contrato
    ON Cliente.ID_Cliente = Contrato.ID_Cliente;


    SELECT
    Departamento.Nome AS Departamento,
    Empregado.Nome AS Empregado,
    Empregado.Cargo
FROM Departamento
FULL OUTER JOIN Empregado
    ON Departamento.ID_Departamento = Empregado.ID_Departamento;