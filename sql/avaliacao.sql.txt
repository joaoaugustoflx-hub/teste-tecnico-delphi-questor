/* =========================================================
   Avaliação Técnica - Delphi
   Parte 1 - SQL
   Banco de Dados: PostgreSQL
   ========================================================= */

/* =========================================================
   1) Criação das Tabelas
   ========================================================= */


CREATE TABLE CLIENTES (
    ID_CLIENTE INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    NOME        VARCHAR(100) NOT NULL,
    CPF         VARCHAR(11) UNIQUE
);

CREATE TABLE CARROS (
    ID_CARRO        INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    MODELO          VARCHAR(50) NOT NULL,
    DT_LANCAMENTO   DATE
);

CREATE TABLE VENDAS (
    ID_VENDA    INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    ID_CLIENTE  INTEGER NOT NULL,
    ID_CARRO    INTEGER NOT NULL,
    DT_VENDA    DATE NOT NULL,

    CONSTRAINT FK_VENDAS_CLIENTES
        FOREIGN KEY (ID_CLIENTE)
        REFERENCES CLIENTES(ID_CLIENTE),

    CONSTRAINT FK_VENDAS_CARROS
        FOREIGN KEY (ID_CARRO)
        REFERENCES CARROS(ID_CARRO)
);


/* =========================================================
   2) Quantidade de vendas do carro Marea
   ========================================================= */

SELECT COUNT(*)
FROM VENDAS V
JOIN CARROS C ON C.ID_CARRO = V.ID_CARRO
WHERE C.MODELO = 'Marea'



/* =========================================================
   3) Quantidade de vendas do carro Uno por cliente
   ========================================================= */

SELECT CL.ID_CLIENTE, CL.NOME, COUNT(*) AS QTD
FROM VENDAS V
JOIN CARROS C ON C.ID_CARRO = V.ID_CARRO
JOIN CLIENTES CL ON CL.ID_CLIENTE = V.ID_CLIENTE
WHERE C.MODELO = 'Uno'
GROUP BY CL.ID_CLIENTE, CL.NOME


/* =========================================================
   4) Quantidade de clientes que não efetuaram venda
   ========================================================= */

SELECT COUNT(*)
FROM CLIENTES C
LEFT JOIN VENDAS V ON V.ID_CLIENTE = C.ID_CLIENTE
WHERE V.ID_VENDA IS NULL;


/* =========================================================
   5) Clientes sorteados
   Regras:
   - Apenas clientes cujo CPF inicia com '0'
   - Apenas carros com lançamento em 2021
   - Cliente não pode ter comprado mais de um Marea
   - Apenas os 15 primeiros por data da venda
   ========================================================= */

SELECT CL.ID_CLIENTE, CL.NOME, CL.CPF, V.DT_VENDA
FROM VENDAS V
JOIN CLIENTES CL ON CL.ID_CLIENTE = V.ID_CLIENTE
JOIN CARROS C ON C.ID_CARRO = V.ID_CARRO
WHERE C.MODELO = 'Marea' AND YEAR(C.DT_LANCAMENTO) = 2021
AND CL.CPF LIKE '0%' AND CL.ID_CLIENTE NOT IN (
        SELECT V2.ID_CLIENTE
        FROM VENDAS V2
        JOIN CARROS C2 ON C2.ID_CARRO = V2.ID_CARRO
        WHERE C2.MODELO = 'Marea'
        GROUP BY V2.ID_CLIENTE
        HAVING COUNT(*) > 1
    )
ORDER BY V.DT_VENDA LIMIT 15;


/* =========================================================
   Parte 2 - Questão 2
   Excluir vendas dos clientes NÃO sorteados
   (sem utilizar IN)
   ========================================================= */

DELETE FROM VENDAS V
WHERE NOT EXISTS (
  SELECT 1
  FROM CLIENTES C
  JOIN VENDAS V2   ON V2.ID_CLIENTE = C.ID_CLIENTE
  JOIN CARROS CA   ON CA.ID_CARRO   = V2.ID_CARRO
  WHERE
    C.ID_CLIENTE = V.ID_CLIENTE
    AND C.CPF LIKE '0%'
    AND CA.MODELO = 'Marea'
    AND YEAR(V2.DATA_VENDA) = 2021
  GROUP BY C.ID_CLIENTE
  HAVING COUNT(*) = 1
  ORDER BY MIN(V2.DATA_VENDA)
  LIMIT 15
);

