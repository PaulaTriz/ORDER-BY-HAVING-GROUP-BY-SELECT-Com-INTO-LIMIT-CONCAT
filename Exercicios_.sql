CREATE DATABASE Aquecimento_Exploração;

USE Aquecimento_Exploração;

-- Tabela de Detalhes de Encomenda
CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY,
    OrderID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT NOT NULL
    );
    
-- Tabela de Clientes
    CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    City VARCHAR(50),
    PostalCode VARCHAR(20)
    );
    
 --  Tabela de Funcionário
    CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    BirthDate DATE
	);
    
-- Tabela de Categorias
    CREATE TABLE Categories (
    CategoryID INT PRIMARY KEY,
    CategoryName VARCHAR(50),
    Description VARCHAR(150)
    );
    
-- Tabela de Fornecedores
    CREATE TABLE Suppliers (
    SupplierID INT PRIMARY KEY,
    SupplierName VARCHAR(100),
    Country VARCHAR(50),
    City VARCHAR(50)
    );
    
-- Tabela de Produtos    
    CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Price DECIMAL(10,2),
    CategoryID INT,
    SupplierID INT 
    );
    
-- Tabela de Encomendas
    CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    EmployeeID INT,
    OrderDate DATE
    );
    
-- Tabela de Transportadoras
    CREATE TABLE Shippers (
    ShipperID INT PRIMARY KEY,
    ShipperName VARCHAR(50),
    City VARCHAR(50)
    );

-- INSERÇÃO DE DADOS
INSERT INTO Customers VALUES 
(1, 'Ana Silva', 'Lisboa', '1000-001'),
(2, 'Bruno Sousa', 'Porto', '4000-002'),
(3, 'Carlos Santos', 'Lisboa', '1000-001'),
(4, 'Daniela Lima', 'Braga', '4700-003'),
(5, 'Eduardo Rocha', 'Coimbra', '3000-004'),
(6, 'Fernanda Alvares', 'Lisboa', '1000-001');

INSERT INTO Employees VALUES 
(1, 'João', 'Ramos', '1985-04-12'),
(2, 'Maria', 'Ferreira', '1990-08-22'),
(3, 'Pedro', 'Oliveira', '1978-11-05');

INSERT INTO Categories VALUES 
(1, 'Bebidas', 'Sumos, refrigerantes e águas'),
(2, 'Doces', 'Chocolates e biscoitos'),
(3, 'Laticínios', 'Queijos e leites');

INSERT INTO Suppliers VALUES 
(1, 'Distribuidora Norte', 'Portugal', 'Porto'),
(2, 'Importações Sul', 'Espanha', 'Madrid'),
(3, 'Lácteos Centro', 'Portugal', 'Coimbra');

INSERT INTO Products VALUES 
(1, 'Sumo de Laranja', 1.50, 1, 1),
(2, 'Chocolate Negro', 2.30, 2, 2),
(3, 'Água Mineral', 0.80, 1, 1),
(4, 'Biscoito de Aveia', 1.90, 2, 2),
(5, 'Vinho Tinto', 15.00, 1, 1),
(6, 'Queijo Fresco', 3.20, 3, 3);

INSERT INTO OrderDetails VALUES 
(1, 101, 1, 20),
(2, 102, 2, 12),
(3, 103, 3, 30),
(4, 104, 4, 8),
(5, 105, 5, 40),
(6, 101, 2, 15);

INSERT INTO Orders VALUES
(101, 1, '2026-01-10'),
(102, 2, '2026-01-11'),
(103, 1, '2026-01-11'),
(104, 3, '2026-01-12'),
(105, 2, '2026-01-12');

INSERT INTO Shippers VALUES
(1, 'Expresso Trans', 'Lisboa'),
(2, 'Rápido Entrega', 'Porto');

-- 1
SELECT ProductName, (Price * 2) AS DobroDoPreco 
FROM Products 
LIMIT 10;

-- 2
SELECT CONCAT('O produto ', ProductName, ' custa ', Price, ' euros') AS DescricaoPreco
FROM Products
ORDER BY Price ASC
LIMIT 5;

-- 3
SELECT OrderDetailID, (Quantity * 10) AS ValorTotalFicticio
FROM OrderDetails
LIMIT 15;

-- 4
SELECT CONCAT(FirstName, ' ', LastName, ' - Funcionário Senai') AS NomeFuncionario
FROM Employees
LIMIT 3;

-- 5
SELECT ProductName, Price, (Price * 0.85) AS PrecoComDesconto
FROM Products
ORDER BY Price DESC
LIMIT 8;

--  6
SELECT CONCAT(CustomerName, ' - ', City) AS ClienteCidade
FROM Customers
ORDER BY CustomerName ASC
LIMIT 12;

--  7
SELECT OrderDetailID, (100 - Quantity) AS DiferencaStock
FROM OrderDetails
LIMIT 20;

--  8
SELECT CONCAT(CategoryName, ' - ', Description) AS CategoriaDetalhe
FROM Categories
LIMIT 5;

--  9
SELECT SupplierName, (50 * 10.00) AS CustoEstimadoFicticio 
FROM Suppliers
LIMIT 10;

--  10
SELECT CONCAT(City, ', ', PostalCode) AS MoradaCompleta 
FROM Customers
LIMIT 25;

--  11
SELECT City, COUNT(*) AS TotalClientes
FROM Customers
GROUP BY City
ORDER BY TotalClientes DESC
LIMIT 5;

--  12
SELECT CategoryID, COUNT(*) AS TotalProdutos
FROM Products
GROUP BY CategoryID
LIMIT 3;

-- 13
SELECT EmployeeID, COUNT(*) AS TotalEncomendas
FROM Orders
GROUP BY EmployeeID
ORDER BY TotalEncomendas DESC
LIMIT 5;

-- 14
SELECT Country, COUNT(*) AS TotalFornecedores
FROM Suppliers
GROUP BY Country
LIMIT 10;

-- 15
SELECT OrderID, COUNT(DISTINCT ProductID) AS TiposProdutos
FROM OrderDetails
GROUP BY OrderID
LIMIT 15;    

-- 16
SELECT City, COUNT(*) 
FROM Shippers
GROUP BY City 
LIMIT 2;

-- 17
SELECT SupplierID, COUNT(*) 
FROM Products
GROUP BY SupplierID
LIMIT 5;

-- 18
SELECT OrderDate, COUNT(*) 
FROM Orders
GROUP BY OrderDate
ORDER BY COUNT(*)
 DESC LIMIT 10;
 
-- 19
SELECT PostalCode, COUNT(*) 
FROM Customers
GROUP BY PostalCode
LIMIT 8;

-- 20
SELECT COUNT(DISTINCT CategoryID)
FROM Products;

-- 21
SELECT Country, COUNT(*) 
FROM Customers
GROUP BY Country
HAVING COUNT(*) > 5;

-- 22
SELECT EmployeeID 
FROM Orders
GROUP BY EmployeeID 
HAVING COUNT(*) > 10;

-- 23
SELECT CategoryID 
FROM Products
GROUP BY CategoryID 
HAVING COUNT(*) > 12;

-- 24
SELECT City 
FROM Suppliers
GROUP BY City
HAVING COUNT(*) = 2;

-- 25
SELECT OrderID 
FROM OrderDetails
GROUP BY OrderID
HAVING COUNT(DISTINCT ProductID) > 3;

-- 26
SELECT City 
FROM Customers
GROUP BY City
HAVING COUNT(*) > 3;

-- 27
SELECT SupplierID 
FROM Products 
GROUP BY SupplierID
HAVING COUNT(*) < 5;

-- 28
SELECT CategoryID 
FROM Products 
GROUP BY CategoryID
HAVING COUNT(*) > 1;

-- 29
SELECT YEAR(BirthDate) 
FROM Employees
GROUP BY YEAR(BirthDate)
HAVING COUNT(*) > 1;

-- 30
SELECT City 
FROM Shippers 
GROUP BY City
HAVING COUNT(*) > 1;

-- 31
CREATE TABLE TopClientes_Senai 
SELECT * 
FROM Customers
LIMIT 10;

-- 32
CREATE TABLE ProdutosCaros 
SELECT *
FROM Products
WHERE Price > 50;

-- 33
CREATE TABLE BackupCategorias 
SELECT *
FROM Categories;

-- 34
CREATE TABLE EquipaVendas 
SELECT Lastname,Fistname
FROM Employees;

-- 35
CREATE TABLE EncomendasRecentes 
SELECT *
FROM Orders
ORDER BY OrderDate
DESC LIMIT 20;

-- 36
CREATE TABLE FornecedoresNacionais 
SELECT *
FROM Suppliers
WHERE City = 'Porto';

-- 37
CREATE TABLE ContactosTransporte 
SELECT ShipperName,City
AS TelefoneFicticio
FROM Shippers;

-- 38
CREATE TABLE DetalhesGrandes 
SELECT *
FROM OrderDetails
WHERE Quantity > 50;

-- 39
CREATE TABLE MailingList 
SELECT CustomerName,CustomeName
AS ContactName
FROM Customrs;

-- 40
CREATE TABLE ProdutosInativos 
SELECT *
FROM Products
WHERE Price = 0;

-- 41
SELECT CONCAT('Categoria Nº ', CategoryID), COUNT(*) 
FROM Products
GROUP BY CategoryID
HAVING COUNT(*) > 5
LIMIT 3;

-- 42
CREATE TABLE ResumoEncomendas
SELECT OrderID,SUM(Quantity)
FROM OrderDetails
GROUP BY OrderID;

-- 43
CREATE TABLE VeteranosSenai 
SELECT CONCAT(FistName, ' ', LastName)
FROM Employees
ORDER BY BirthDate
LIMIT 5;

-- 44
CREATE TABLE CidadesEstrategicas AS SELECT City, COUNT(*) FROM Customers GROUP BY City HAVING COUNT(*) > 2 LIMIT 5;
SELECT City, COUNT(*)
FROM Customers
GROUP BY City
HAVING COUNT(*) > 2
LIMIT 5;

-- 45
SELECT CONCAT('Produto: ', ProductName, ' e IVA: ', (Price * 0.23)) 
FROM Products
LIMIT 15;

-- 46
SELECT ProductID
FROM OrderDetails
GROUP BY ProductID
HAVING AVG(Quantity) > 20;

-- 47
CREATE TABLE ContactosFornecedores 
SELECT CONCAT(Supplier, ' ',ContactName)
FROM Suppliers
LIMIT 10;

-- 48
SELECT EmployeeID 
FROM Orders
GROUP BY EmployeeID
HAVING(COUNT(*)*2) > 50;

-- 49
CREATE TABLE ResumoTransportes 
SELECT ShipperID,COUNT(*)
FROM Orders
GROUP BY ShippersID
LIMIT 2;

-- 50
CREATE TABLE RelatorioFinal 
SELECT CONCAT(E.FistName,' ',E.LastName),COUNT(O.OderID)
FROM Employees E
JOIN Orders O
ON E.EmployeeID = O.EmployeeID
GROUP BY E.EmployeeID
HAVING COUNT(O.OrderID) > 5 
LIMIT 3;