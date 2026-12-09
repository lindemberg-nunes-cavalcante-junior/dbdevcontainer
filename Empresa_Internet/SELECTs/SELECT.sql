
SELECT *
FROM Cliente;


SELECT Nome, Velocidade, Valor
FROM Plano
WHERE Valor > 100;


SELECT ID_Contrato, Inicio_dt, ID_Cliente, ID_Plano
FROM Contrato
WHERE Situacao = true
  AND Inicio_dt >= '2026-01-01 00:00:00';


SELECT forma_pagamento,
       COUNT(*) AS total_pagamentos,
       SUM(Valor) AS valor_total
FROM Pagamento
WHERE Situacao = true
GROUP BY forma_pagamento;


SELECT Nome, Email, Telefone
FROM Cliente
WHERE ID_Cliente IN (
    SELECT ID_Cliente
    FROM Contrato
    WHERE Situacao = true
);