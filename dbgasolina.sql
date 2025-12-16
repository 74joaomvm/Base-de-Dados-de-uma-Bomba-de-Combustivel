
CREATE DATABASE Gasolina_stat;

USE Gasolina_stat;




CREATE TABLE Fornecedor (
    Num_Fornecedor INT IDENTITY PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    Nif VARCHAR(20),
    Morada VARCHAR(200),
    Telefone VARCHAR(20),
    Email VARCHAR(100),
    Inicio_Contrato DATE NOT NULL,
    Fim_Contrato DATE NOT NULL,
    Ativo BIT DEFAULT 1
);




CREATE TABLE TipoCombustivel (
    Num_TipoCombustivel INT IDENTITY PRIMARY KEY,
    Nome VARCHAR(50) NOT NULL,
    Descricao VARCHAR(200),
    Capacidade_Litros DECIMAL(10,2) NOT NULL,
    Margem_Lucro DECIMAL(10,2) NOT NULL
);




CREATE TABLE TipoProduto (
    Num_TipoProduto INT IDENTITY PRIMARY KEY,
    Descricao VARCHAR(100) NOT NULL
);




CREATE TABLE Produto (
    Num_Produto INT IDENTITY PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    Num_TipoProduto INT NULL,
    Num_TipoCombustivel INT NULL,
    Margem_Lucro DECIMAL(10,2) NOT NULL,
    CONSTRAINT FK_Produto_TipoProduto
        FOREIGN KEY (Num_TipoProduto) REFERENCES TipoProduto(Num_TipoProduto),
    CONSTRAINT FK_Produto_TipoCombustivel
        FOREIGN KEY (Num_TipoCombustivel) REFERENCES TipoCombustivel(Num_TipoCombustivel)
);



CREATE TABLE Stock (
    Num_Produto INT PRIMARY KEY,
    Quantidade DECIMAL(10,2) NOT NULL DEFAULT 0,
    PontoEncomenda DECIMAL(10,2) NOT NULL,
    PrazoMedioDias INT NOT NULL,
    CONSTRAINT FK_Stock_Produto
        FOREIGN KEY (Num_Produto) REFERENCES Produto(Num_Produto)
);



CREATE TABLE Cliente (
    Num_Cliente INT IDENTITY PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    NIF VARCHAR(20),
    Telemovel VARCHAR(20),
    Email VARCHAR(100),
    DataRegisto DATE NOT NULL DEFAULT GETDATE(),
    Pontos INT NOT NULL DEFAULT 0
);



CREATE TABLE Compra (
    Num_Compra INT IDENTITY PRIMARY KEY,
    Num_Fornecedor INT NOT NULL,
    DataCompra DATE NOT NULL,
    DataPagamentoPrevista DATE NOT NULL,
    DataPagamentoEfetuado DATE NULL,
    CONSTRAINT FK_Compra_Fornecedor
        FOREIGN KEY (Num_Fornecedor) REFERENCES Fornecedor(Num_Fornecedor)
);



CREATE TABLE Detalhe_Compra (
    Num_DetalheCompra INT IDENTITY PRIMARY KEY,
    Num_Compra INT NOT NULL,
    Num_Produto INT NOT NULL,
    Quantidade DECIMAL(10,2) NOT NULL,
    Preco_Compra DECIMAL(10,2) NOT NULL,
    CONSTRAINT FK_DetalheCompra_Compra
        FOREIGN KEY (Num_Compra) REFERENCES Compra(Num_Compra),
    CONSTRAINT FK_DetalheCompra_Produto
        FOREIGN KEY (Num_Produto) REFERENCES Produto(Num_Produto)
);



CREATE TABLE Venda (
    Num_Venda INT IDENTITY PRIMARY KEY,
    Num_Cliente INT NULL,
    DataVenda DATETIME NOT NULL DEFAULT GETDATE(),
    Total DECIMAL(10,2),
    CONSTRAINT FK_Venda_Cliente
        FOREIGN KEY (Num_Cliente) REFERENCES Cliente(Num_Cliente)
);



CREATE TABLE VendaDetalhe (
    Num_VendaDetalhe INT IDENTITY PRIMARY KEY,
    Num_Venda INT NOT NULL,
    Num_Produto INT NOT NULL,
    Num_Bomba INT NULL,
    Quantidade DECIMAL(10,2) NOT NULL,
    PrecoVenda DECIMAL(10,2) NOT NULL,
    Desconto DECIMAL(10,2) DEFAULT 0,
    CONSTRAINT FK_VendaDetalhe_Venda
        FOREIGN KEY (Num_Venda) REFERENCES Venda(Num_Venda),
    CONSTRAINT FK_VendaDetalhe_Produto
        FOREIGN KEY (Num_Produto) REFERENCES Produto(Num_Produto)
);



CREATE TABLE Oferta (
    Num_Oferta INT IDENTITY PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    PontosNecessarios INT NOT NULL
);



CREATE TABLE OfertaCliente (
    Num_OfertaCliente INT IDENTITY PRIMARY KEY,
    Num_Cliente INT NOT NULL,
    Num_Oferta INT NOT NULL,
    Data_Atribuicao DATE NOT NULL DEFAULT GETDATE(),
    CONSTRAINT FK_OfertaCliente_Cliente
        FOREIGN KEY (Num_Cliente) REFERENCES Cliente(Num_Cliente),
    CONSTRAINT FK_OfertaCliente_Oferta
        FOREIGN KEY (Num_Oferta) REFERENCES Oferta(Num_Oferta)
);



CREATE TABLE MetodoPagamento (
    Num_MetodoPagamento INT IDENTITY PRIMARY KEY,
    Descricao VARCHAR(50) NOT NULL
);

ALTER TABLE Venda ADD Num_MetodoPagamento INT NULL;

ALTER TABLE Venda ADD CONSTRAINT FK_Venda_MetodoPagamento
    FOREIGN KEY (Num_MetodoPagamento) REFERENCES MetodoPagamento(Num_MetodoPagamento);



CREATE TABLE LogStock (
    Num_Log_Stock INT IDENTITY PRIMARY KEY,
    Num_Produto INT NOT NULL,
    Data_Movimento DATETIME NOT NULL DEFAULT GETDATE(),
    Tipo_Movimento VARCHAR(20) NOT NULL,
    Quantidade DECIMAL(10,2),
    Quantidade_Anterior DECIMAL(10,2),
    Quantidade_Nova DECIMAL(10,2),
    CONSTRAINT FK_LogStock_Produto
        FOREIGN KEY (Num_Produto) REFERENCES Produto(Num_Produto)
);



CREATE TABLE Bomba (
    Num_Bomba INT IDENTITY PRIMARY KEY,
    Identificador VARCHAR(50) NOT NULL,
    Num_TipoCombustivel INT NOT NULL,
    Ativo BIT NOT NULL DEFAULT 1,
    CONSTRAINT FK_Bomba_TipoCombustivel
        FOREIGN KEY (Num_TipoCombustivel) REFERENCES TipoCombustivel(Num_TipoCombustivel)
);

ALTER TABLE VendaDetalhe
ADD CONSTRAINT FK_VendaDetalhe_Bomba
    FOREIGN KEY (Num_Bomba) REFERENCES Bomba(Num_Bomba);



CREATE TABLE MovimentoPontos (
    Num_Movimento_Pontos INT IDENTITY PRIMARY KEY,
    Num_Cliente INT NOT NULL,
    Data_Movimento DATETIME NOT NULL DEFAULT GETDATE(),
    Tipo_Movimento VARCHAR(20) NOT NULL,
    Pontos INT NOT NULL,
    Descricao VARCHAR(200),
    CONSTRAINT FK_MovimentoPontos_Cliente
        FOREIGN KEY (Num_Cliente) REFERENCES Cliente(Num_Cliente)
);




INSERT INTO Fornecedor VALUES
('BP Portugal','500000001','Av. Liberdade 100, Lisboa','211000001','comercial@bp.pt','2024-01-01','2026-12-31',1),
('Galp Energia','500000002','Rua Tomás Fonseca, Lisboa','211000002','vendas@galp.com','2023-06-01','2025-05-31',1),
('Repsol Portugal','500000003','Rua do Fogo 50, Porto','225000003','clientes@repsol.pt','2022-01-01','2024-12-31',0),
('SuperBock Bebidas','500000004','Leça do Balio, Matosinhos','229000004','distribuicao@sb.pt','2024-03-01','2027-03-01',1);


INSERT INTO TipoCombustivel VALUES
('Gasóleo Simples','Gasóleo simples',30000,0.12),
('Gasolina 95 Simples','Gasolina 95',25000,0.14),
('Gasolina 98','Gasolina 98 premium',15000,0.16),
('GPL Auto','Gás liquefeito automóvel',12000,0.10);



INSERT INTO TipoProduto VALUES
('Bebidas'),
('Snacks'),
('Higiene'),
('Acessórios');



INSERT INTO Produto VALUES
('Gasóleo Simples',NULL,1,0.12),
('Gasolina 95 Simples',NULL,2,0.14),
('Coca-Cola 33cl',1,NULL,0.25),
('Batata Frita 45g',2,NULL,0.30),
('Gel Desinfetante 100ml',3,NULL,0.22),
('Ambientador Carro',4,NULL,0.28);



INSERT INTO Stock VALUES
(1,20000,5000,3),
(2,15000,4000,3),
(3,200,50,7),
(4,150,40,7),
(5,80,20,10),
(6,60,15,15);



INSERT INTO Cliente VALUES
('João Silva','123456789','919000001','joao.silva@hotmail.com','2024-01-10',120),
('Maria Fernandes','234567890','926000002','maria.fernandes@ualgpt','2024-02-05',80),
('Empresa XPTO','509123456','214000003','contabilidade@gmail.com','2024-03-20',350),
('Ana Marques','345678901','932000004','ana.marques@gmail.com','2024-04-15',40);



INSERT INTO MetodoPagamento VALUES
('Dinheiro'),
('Multibanco'),
('MB WAY'),
('Transferência Bancária');



INSERT INTO Bomba VALUES
('Bomba 1 - Gasóleo',1,1),
('Bomba 2 - Gasóleo',1,1),
('Bomba 3 - Gasolina 95',2,1),
('Bomba 4 - Gasolina 98',3,1),
('Bomba 5 - GPL',4,1);



INSERT INTO Oferta VALUES
('Café grátis',30),
('Lavagem rápida exterior',80),
('Desconto 5€ combustível',150),
('Lanterna de bolso',200);



INSERT INTO OfertaCliente VALUES
(1,1,'2024-05-01'),
(2,1,'2024-06-10'),
(3,3,'2024-07-15'),
(1,2,'2024-08-05');



INSERT INTO Compra VALUES
(1,'2024-05-01','2024-05-31','2024-05-25'),
(2,'2024-05-10','2024-06-09',NULL),
(4,'2024-05-15','2024-06-14','2024-06-10'),
(1,'2024-06-01','2024-06-30',NULL);



INSERT INTO Detalhe_Compra VALUES
(1,1,10000,1.20),
(2,2,8000,1.45),
(3,3,300,0.40),
(3,4,250,0.30);



INSERT INTO Venda VALUES
(1,'2024-05-20 09:15',65.50,2),
(2,'2024-05-21 18:30',42.30,1),
(3,'2024-05-22 11:00',120.00,4),
(4,'2024-05-23 16:45',15.80,3);



INSERT INTO VendaDetalhe VALUES
(1,1,1,40,1.60,0),
(1,3,NULL,2,1.20,0.10),
(2,2,3,30,1.80,0),
(3,1,2,60,1.58,2.00),
(4,4,NULL,3,1.00,0);




CREATE FUNCTION udfCalcularPrecoVenda(
    @Preco_Compra DECIMAL(10,2), 
    @Margem_Lucro DECIMAL(10,2))
RETURNS DECIMAL(10,2)
AS
BEGIN
    RETURN @Preco_Compra * (1 + @Margem_Lucro);
END;


SELECT dbo.udfCalcularPrecoVenda(0.28, 0.30) as PreçoCalculado;





CREATE FUNCTION udfCalculaPontos
(
    @ValorTotal DECIMAL(10,2)
)
RETURNS INT
AS
BEGIN
    DECLARE @Pontos INT;

    SET @Pontos = CAST(@ValorTotal AS INT);

    RETURN @Pontos;
END;


SELECT dbo.udfCalculaPontos(75) AS Pontos;




CREATE TRIGGER trg_AtualizaStock_AposCompra
ON Detalhe_Compra
AFTER INSERT
AS
BEGIN
    UPDATE Stock
    SET Stock.Quantidade = Stock.Quantidade + inserted.Quantidade
    FROM Stock JOIN inserted ON Stock.Num_Produto = inserted.Num_Produto;

    INSERT INTO LogStock
    SELECT
        inserted.Num_Produto,
        GETDATE(),
        'COMPRA',
        inserted.Quantidade,
        Stock.Quantidade - inserted.Quantidade,
        Stock.Quantidade
    FROM inserted JOIN Stock ON inserted.Num_Produto = Stock.Num_Produto;
END;

INSERT INTO Detalhe_Compra (Num_Compra, Num_Produto, Quantidade, Preco_Compra)
VALUES (1, 3, 50, 0.50);



SELECT * FROM Stock WHERE Num_Produto = 3;
SELECT * FROM LogStock WHERE Num_Produto = 3 ORDER BY Num_Log_Stock DESC;



CREATE TRIGGER trg_AtualizaStock_AposVenda
ON VendaDetalhe
AFTER INSERT
AS
BEGIN
    UPDATE Stock
    SET Stock.Quantidade = Stock.Quantidade - inserted.Quantidade
    FROM Stock JOIN inserted ON Stock.Num_Produto = inserted.Num_Produto;

    INSERT INTO LogStock
    SELECT
        inserted.Num_Produto,
        GETDATE(),
        'VENDA',
        inserted.Quantidade,
        Stock.Quantidade + inserted.Quantidade,
        Stock.Quantidade
    FROM inserted JOIN Stock ON inserted.Num_Produto = Stock.Num_Produto;
END;

INSERT INTO VendaDetalhe (Num_Venda, Num_Produto, Num_Bomba, Quantidade, PrecoVenda)
VALUES (1, 3, NULL, 5, 1.20);

INSERT INTO VendaDetalhe (Num_Venda, Num_Produto, Num_Bomba, Quantidade, PrecoVenda)
VALUES (1, 3, NULL, 700, 1.20);


SELECT * FROM Stock WHERE Num_Produto = 3;
SELECT * FROM LogStock WHERE Num_Produto = 3 ORDER BY Num_Log_Stock DESC;



CREATE TRIGGER trg_AtribuiPontos_AposVenda
ON Venda
AFTER INSERT
AS
BEGIN
    UPDATE Cliente
    SET Cliente.Pontos = Cliente.Pontos + dbo.udfCalculaPontos(inserted.Total)
    FROM Cliente JOIN inserted ON inserted.Num_Cliente = Cliente.Num_Cliente;

    INSERT INTO MovimentoPontos
    SELECT
        inserted.Num_Cliente,
        GETDATE(),
        'ACUMULO',
        dbo.udfCalculaPontos(inserted.Total),
        'Atribuição de pontos da venda ' + CAST(inserted.Num_Venda AS VARCHAR)
    FROM inserted;
END;

INSERT INTO Venda (Num_Cliente, DataVenda, Total, Num_MetodoPagamento)
VALUES (1, GETDATE(), 20.00, 1);

SELECT * FROM Cliente WHERE Num_Cliente = 1;
SELECT * FROM MovimentoPontos WHERE Num_Cliente = 1 ORDER BY Num_Movimento_Pontos DESC;



CREATE TRIGGER trg_OfertaCliente_UtilizacaoPontos
ON OfertaCliente
INSTEAD OF INSERT
AS
BEGIN
    INSERT INTO OfertaCliente
    SELECT inserted.Num_Cliente, inserted.Num_Oferta, GETDATE()
    FROM inserted
    JOIN Cliente ON Cliente.Num_Cliente = inserted.Num_Cliente
    JOIN Oferta ON Oferta.Num_Oferta = inserted.Num_Oferta
    WHERE Cliente.Pontos >= Oferta.PontosNecessarios;

    UPDATE Cliente
    SET Cliente.Pontos = Cliente.Pontos - Oferta.PontosNecessarios
    FROM Cliente
    JOIN inserted ON Cliente.Num_Cliente = inserted.Num_Cliente
    JOIN Oferta ON Oferta.Num_Oferta = inserted.Num_Oferta
    WHERE Cliente.Pontos >= Oferta.PontosNecessarios;

    INSERT INTO MovimentoPontos
    SELECT 
        inserted.Num_Cliente,
        GETDATE(),
        'UTILIZACAO',
        -Oferta.PontosNecessarios,
        'Utilização da oferta: ' + Oferta.Nome
    FROM inserted JOIN Oferta ON Oferta.Num_Oferta = inserted.Num_Oferta;
END;

INSERT INTO OfertaCliente (Num_Cliente, Num_Oferta)
VALUES (1, 1);

SELECT * FROM Cliente WHERE Num_Cliente = 1;
SELECT * FROM MovimentoPontos WHERE Num_Cliente = 1 ORDER BY Num_Movimento_Pontos DESC;




CREATE VIEW VendasPorMetodoPagamento 
AS
SELECT MetodoPagamento.Descricao,
       COUNT(Venda.Num_Venda) AS NumeroVendas,
       SUM(Venda.Total) AS TotalVendido
FROM Venda
LEFT JOIN MetodoPagamento ON MetodoPagamento.Num_MetodoPagamento = Venda.Num_MetodoPagamento
GROUP BY MetodoPagamento.Descricao;


SELECT * FROM VendasPorMetodoPagamento;






CREATE VIEW ResumoMensal_Vendas_Compras
AS

WITH Vendas AS (
    SELECT YEAR(DataVenda) AS Ano,
           MONTH(DataVenda) AS Mes,
           SUM(Total) AS TotalVendas
    FROM Venda
    GROUP BY YEAR(DataVenda), MONTH(DataVenda)
),
Compras AS (
    SELECT YEAR(Compra.DataCompra) AS Ano,
           MONTH(Compra.DataCompra) AS Mes,
           SUM(Detalhe_Compra.Quantidade * Detalhe_Compra.Preco_Compra) AS TotalCompras
    FROM Compra
    JOIN Detalhe_Compra ON Compra.Num_Compra = Detalhe_Compra.Num_Compra
    GROUP BY YEAR(Compra.DataCompra), MONTH(Compra.DataCompra)
)

SELECT Vendas.Ano, Vendas.Mes, Vendas.TotalVendas,
       ISNULL(Compras.TotalCompras,0) AS TotalCompras,
       Vendas.TotalVendas - ISNULL(Compras.TotalCompras,0) AS Saldo
FROM Vendas
LEFT JOIN Compras ON Compras.Ano = Vendas.Ano AND Compras.Mes = Vendas.Mes

UNION

SELECT Compras.Ano, Compras.Mes, 0,
       Compras.TotalCompras,
       -Compras.TotalCompras
FROM Compras
LEFT JOIN Vendas ON Vendas.Ano = Compras.Ano AND Vendas.Mes = Compras.Mes
WHERE Vendas.Ano IS NULL;


SELECT * FROM ResumoMensal_Vendas_Compras
ORDER BY Ano, Mes;







CREATE PROCEDURE uspListaComprasPorPeriodo
    @DataInicio DATE,
    @DataFim DATE
AS
BEGIN
    SELECT 
        Compra.Num_Compra,
        Fornecedor.Nome AS Fornecedor,
        Compra.DataCompra,
        Compra.DataPagamentoPrevista,
        Compra.DataPagamentoEfetuado,
        CASE WHEN Compra.DataPagamentoEfetuado IS NULL THEN 'Pendente'
             ELSE 'Pago' END AS EstadoPagamento,
        SUM(Detalhe_Compra.Quantidade * Detalhe_Compra.Preco_Compra) AS TotalCompra
    FROM Compra
    JOIN Fornecedor ON Fornecedor.Num_Fornecedor = Compra.Num_Fornecedor
    JOIN Detalhe_Compra ON Detalhe_Compra.Num_Compra = Compra.Num_Compra
    WHERE Compra.DataCompra BETWEEN @DataInicio AND @DataFim
    GROUP BY Compra.Num_Compra, Fornecedor.Nome,
             Compra.DataCompra, Compra.DataPagamentoPrevista, Compra.DataPagamentoEfetuado;
END;



EXEC uspListaComprasPorPeriodo 
    @DataInicio = '2024-01-01',
    @DataFim = '2024-12-31';




CREATE PROCEDURE uspListaVendasPorPeriodo
    @DataInicio DATE,
    @DataFim DATE
AS
BEGIN
    SELECT 
        Venda.Num_Venda,
        Venda.DataVenda,
        Cliente.Nome AS Cliente,
        Venda.Total
    FROM Venda
    LEFT JOIN Cliente ON Cliente.Num_Cliente = Venda.Num_Cliente
    WHERE Venda.DataVenda BETWEEN @DataInicio AND DATEADD(DAY,1,@DataFim);
END;


EXEC uspListaVendasPorPeriodo
    @DataInicio = '2024-01-01',
    @DataFim = '2024-12-31';




CREATE PROCEDURE uspContaCorrenteFornecedores
    @DataInicio DATE,
    @DataFim DATE
AS
BEGIN
    WITH Dados AS (
        SELECT Compra.Num_Fornecedor,
               SUM(Detalhe_Compra.Quantidade * Detalhe_Compra.Preco_Compra) AS ValorCompras,
               SUM(CASE WHEN Compra.DataPagamentoEfetuado IS NOT NULL
                        THEN Detalhe_Compra.Quantidade * Detalhe_Compra.Preco_Compra ELSE 0 END) AS ValorPago
        FROM Compra
        JOIN Detalhe_Compra ON Compra.Num_Compra = Detalhe_Compra.Num_Compra
        WHERE Compra.DataCompra BETWEEN @DataInicio AND @DataFim
        GROUP BY Compra.Num_Fornecedor
    )
    SELECT Fornecedor.Nome,
           ISNULL(Dados.ValorCompras,0) AS ValorCompras,
           ISNULL(Dados.ValorPago,0) AS ValorPago,
           ISNULL(Dados.ValorCompras,0) - ISNULL(Dados.ValorPago,0) AS ValorEmDivida
    FROM Fornecedor
    LEFT JOIN Dados ON Dados.Num_Fornecedor = Fornecedor.Num_Fornecedor;
END;


EXEC uspContaCorrenteFornecedores
    @DataInicio = '2024-01-01',
    @DataFim = '2024-12-31';



CREATE PROCEDURE uspListaDescontosPorPeriodo
    @DataInicio DATE,
    @DataFim DATE
AS
BEGIN
    SELECT
        Venda.Num_Venda,
        Venda.DataVenda,
        Cliente.Nome AS Cliente,
        Produto.Nome AS Produto,
        VendaDetalhe.Quantidade,
        VendaDetalhe.Desconto,
        VendaDetalhe.Desconto * VendaDetalhe.Quantidade AS TotalDescontoLinha
    FROM VendaDetalhe
    JOIN Venda ON Venda.Num_Venda = VendaDetalhe.Num_Venda
    JOIN Produto ON Produto.Num_Produto = VendaDetalhe.Num_Produto
    LEFT JOIN Cliente ON Cliente.Num_Cliente = Venda.Num_Cliente
    WHERE Venda.DataVenda BETWEEN @DataInicio AND DATEADD(DAY,1,@DataFim)
      AND VendaDetalhe.Desconto > 0;
END;



EXEC uspListaDescontosPorPeriodo
    @DataInicio = '2024-01-01',
    @DataFim = '2024-12-31';





CREATE PROCEDURE uspListaOfertasPorPeriodo
    @DataInicio DATE,
    @DataFim DATE
AS
BEGIN
    SELECT
        OfertaCliente.Num_OfertaCliente,
        OfertaCliente.Data_Atribuicao,
        Cliente.Nome AS Cliente,
        Oferta.Nome AS Oferta,
        Oferta.PontosNecessarios
    FROM OfertaCliente
    JOIN Cliente ON Cliente.Num_Cliente = OfertaCliente.Num_Cliente
    JOIN Oferta ON Oferta.Num_Oferta = OfertaCliente.Num_Oferta
    WHERE OfertaCliente.Data_Atribuicao BETWEEN @DataInicio AND @DataFim;
END;


EXEC uspListaOfertasPorPeriodo
    @DataInicio = '2024-01-01',
    @DataFim = '2024-12-31';




CREATE PROCEDURE uspListaEncomendasNaoSatisfeitas
    @DataInicio DATE,
    @DataFim DATE
AS
BEGIN
    SELECT 
        Compra.Num_Compra,
        Fornecedor.Nome AS Fornecedor,
        Compra.DataCompra,
        Compra.DataPagamentoPrevista,
        SUM(Detalhe_Compra.Quantidade * Detalhe_Compra.Preco_Compra) AS ValorCompra
    FROM Compra
    JOIN Fornecedor ON Fornecedor.Num_Fornecedor = Compra.Num_Fornecedor
    JOIN Detalhe_Compra ON Detalhe_Compra.Num_Compra = Compra.Num_Compra
    WHERE Compra.DataCompra BETWEEN @DataInicio AND @DataFim
      AND Compra.DataPagamentoEfetuado IS NULL
    GROUP BY Compra.Num_Compra, Fornecedor.Nome, Compra.DataCompra, Compra.DataPagamentoPrevista;
END;


EXEC uspListaEncomendasNaoSatisfeitas
    @DataInicio = '2024-01-01',
    @DataFim = '2024-12-31';






INSERT INTO Detalhe_Compra (Num_Compra, Num_Produto, Quantidade, Preco_Compra)
VALUES (2, 4, 500, 0.28);

SELECT * FROM Stock WHERE Num_Produto = 4;
SELECT TOP 5 * FROM LogStock WHERE Num_Produto = 4 ORDER BY Num_Log_Stock DESC;
