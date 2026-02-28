



USE master;
GO

-- 1. CERRAR CONEXIONES Y REINICIAR BASE DE DATOS
-- Esto evita el error de "Database is in use"
IF EXISTS (SELECT * FROM sys.databases WHERE name = 'Ventas')
BEGIN
    ALTER DATABASE Ventas SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE Ventas;
END
GO

CREATE DATABASE Ventas;
GO
USE Ventas;

-- 2. CREACIÓN DE TABLAS NIVEL 1 (Padres)
CREATE TABLE Categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL
);

CREATE TABLE Brands (
    brand_id INT PRIMARY KEY,
    brand_name VARCHAR(100) NOT NULL
);

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    phone VARCHAR(20),
    email VARCHAR(100) UNIQUE,
    city VARCHAR(100)
);

CREATE TABLE Stores (
    store_id INT PRIMARY KEY,
    store_name VARCHAR(255) NOT NULL,
    phone VARCHAR(25),
    email VARCHAR(255),
    city VARCHAR(100)
);

-- 3. CREACIÓN DE TABLAS NIVEL 2 (Hijos con FK)
-- Se crean después de las anteriores para que existan las referencias


CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    brand_id INT FOREIGN KEY REFERENCES Brands(brand_id),
    category_id INT FOREIGN KEY REFERENCES Categories(category_id),
    list_price DECIMAL(10,2)
);

CREATE TABLE Stocks (
    store_id INT FOREIGN KEY REFERENCES Stores(store_id),
    product_id INT FOREIGN KEY REFERENCES Products(product_id),
    quantity INT DEFAULT 0,
    PRIMARY KEY (store_id, product_id)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT FOREIGN KEY REFERENCES Customers(customer_id),
    order_status TINYINT NOT NULL, 
    order_date DATE DEFAULT GETDATE(),
    store_id INT FOREIGN KEY REFERENCES Stores(store_id)
);

CREATE TABLE Order_Items (
    order_id INT FOREIGN KEY REFERENCES Orders(order_id),
    item_id INT,
    product_id INT FOREIGN KEY REFERENCES Products(product_id),
    quantity INT NOT NULL,
    list_price DECIMAL(10,2) NOT NULL,
    discount DECIMAL(4,2) DEFAULT 0,
    PRIMARY KEY (order_id, item_id)
);
GO

-- 4. POBLACIÓN DE DATOS 
INSERT INTO Categories VALUES (1, 'Laptops'), (2, 'Audio');
INSERT INTO Brands VALUES (1, 'HP'), (2, 'Sony');
INSERT INTO Stores VALUES (1, 'Central Quito', '022333', 'ventas@central.com', 'Quito');
INSERT INTO Products VALUES (101, 'Laptop HP 15', 1, 1, 800.00);
INSERT INTO Stocks VALUES (1, 101, 50); 
INSERT INTO Customers VALUES (1, 'Ana', 'Perez', '0999', 'ana@mail.com', 'Quito');
GO

-- 5. PROCEDIMIENTOS FUNCIONALES
-- RF01: Reporte
CREATE OR ALTER PROCEDURE Reporte_Ventas_Tienda
    @fecha_inicio DATE,
    @fecha_fin DATE
AS
BEGIN
    SELECT 
        T.store_id, T.store_name, 
        COUNT(DISTINCT O.order_id) AS total_ordenes,
        SUM(I.quantity) AS total_unidades,
        SUM(I.quantity * I.list_price * (1 - I.discount)) AS total_ventas
    FROM Stores T
    INNER JOIN Orders O ON T.store_id = O.store_id
    INNER JOIN Order_Items I ON O.order_id = I.order_id
    WHERE O.order_date BETWEEN @fecha_inicio AND @fecha_fin
    GROUP BY T.store_id, T.store_name;
END;
GO

-- RF04: Validación de Stock
CREATE OR ALTER PROCEDURE Sp_RegistrarVentaSegura
    @order_id INT, @customer_id INT, @store_id INT, @product_id INT, @cantidad INT
AS
BEGIN
    DECLARE @stock_disponible INT;
    SELECT @stock_disponible = quantity FROM Stocks WHERE product_id = @product_id AND store_id = @store_id;

    IF @stock_disponible >= @cantidad
    BEGIN
        INSERT INTO Orders (order_id, customer_id, store_id, order_status) VALUES (@order_id, @customer_id, @store_id, 1);
        UPDATE Stocks SET quantity = quantity - @cantidad WHERE product_id = @product_id AND store_id = @store_id;
        PRINT 'Orden registrada correctamente';
    END
    ELSE
    BEGIN
        PRINT 'Stock insuficiente para realizar la venta'; 
    END
END;
Go