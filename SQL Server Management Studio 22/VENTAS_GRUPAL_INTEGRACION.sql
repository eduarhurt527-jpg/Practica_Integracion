CREATE DATABASE Ventas;
GO

USE Ventas;
GO

CREATE TABLE Brands (
    brand_id INT PRIMARY KEY,
    brand_name VARCHAR(255) NOT NULL
);

CREATE TABLE Categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(255) NOT NULL
);

CREATE TABLE Stores (
    store_id INT PRIMARY KEY,
    store_name VARCHAR(255) NOT NULL,
    phone VARCHAR(25),
    email VARCHAR(255),
    street VARCHAR(255),
    city VARCHAR(255),
    state VARCHAR(10),
    zip_code VARCHAR(5)
);

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(255) NOT NULL,
    last_name VARCHAR(255) NOT NULL,
    phone VARCHAR(25),
    email VARCHAR(255),
    street VARCHAR(255),
    city VARCHAR(255),
    state VARCHAR(10),
    zip_code VARCHAR(5)
);

------------ TABLAS CON SUS RESPECTIVAS RELACIONES-------------------

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    brand_id INT NOT NULL,
    category_id INT NOT NULL,
    model_year SMALLINT NOT NULL,
    list_price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (brand_id) REFERENCES Brands(brand_id),
    FOREIGN KEY (category_id) REFERENCES Categories(category_id)
);

CREATE TABLE Stocks (
    store_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT,
    PRIMARY KEY (store_id, product_id),
    FOREIGN KEY (store_id) REFERENCES Stores(store_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

CREATE TABLE Staffs (
    staff_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) NOT NULL,
    phone VARCHAR(25),
    active TINYINT NOT NULL,
    store_id INT NOT NULL,
    manager_id INT,
    FOREIGN KEY (store_id) REFERENCES Stores(store_id),
    FOREIGN KEY (manager_id) REFERENCES Staffs(staff_id)
);

CREATE TABLE SystemUser (
    id_user VARCHAR(10) PRIMARY KEY,
    usuario VARCHAR(50) NOT NULL,
    pass VARCHAR(50) NOT NULL,
    rol VARCHAR(20),
    staff_id INT,
    FOREIGN KEY (staff_id) REFERENCES Staffs(staff_id)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_status TINYINT NOT NULL,
    order_date DATE NOT NULL,
    required_date DATE NOT NULL,
    shipped_date DATE,
    store_id INT NOT NULL,
    staff_id INT NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (store_id) REFERENCES Stores(store_id),
    FOREIGN KEY (staff_id) REFERENCES Staffs(staff_id)
);

CREATE TABLE Order_items (
    order_id INT NOT NULL,
    item_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    list_price DECIMAL(10,2) NOT NULL,
    discount DECIMAL(4,2) NOT NULL,
    PRIMARY KEY (order_id, item_id),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

INSERT INTO Brands VALUES
(1,'Nike'),(2,'Adidas'),(3,'Puma'),(4,'Reebok'),(5,'Fila'),
(6,'New Balance'),(7,'Under Armour'),(8,'Venus'),(9,'Converse'),(10,'Vans');

INSERT INTO Categories VALUES
(1,'Zapatillas'),(2,'Ropa'),(3,'Accesorios'),(4,'Deportivo'),
(5,'Casual'),(6,'Running'),(7,'Training'),(8,'Urbano'),(9,'Outdoor'),(10,'Moda');

INSERT INTO Stores VALUES
(1,'Store Norte','099111111','norte@ventas.com','Av 1','Quito','P','17001'),
(2,'Store Sur','099222222','sur@ventas.com','Av 2','Quito','P','17002'),
(3,'Store Centro','099333333','centro@ventas.com','Av 3','Guayaquil','G','09001'),
(4,'Store Mall','099444444','mall@ventas.com','Av 4','Cuenca','A','01001'),
(5,'Store Plaza','099555555','plaza@ventas.com','Av 5','Manta','M','13001'),
(6,'Store City','099666666','city@ventas.com','Av 6','Loja','L','11001'),
(7,'Store Urban','099777777','urban@ventas.com','Av 7','Ambato','T','18001'),
(8,'Store Sport','099888888','sport@ventas.com','Av 8','Riobamba','C','06001'),
(9,'Store Outlet','099999999','outlet@ventas.com','Av 9','Ibarra','I','10001'),
(10,'Store Express','098000000','express@ventas.com','Av 10','Esmeraldas','E','08001');

INSERT INTO Customers VALUES
(1,'Juan','Perez','099111','juan@mail.com','Calle 1','Quito','P','17001'),
(2,'Maria','Lopez','099222','maria@mail.com','Calle 2','Quito','P','17002'),
(3,'Carlos','Gomez','099333','carlos@mail.com','Calle 3','Guayaquil','G','09001'),
(4,'Ana','Vera','099444','ana@mail.com','Calle 4','Cuenca','A','01001'),
(5,'Luis','Mora','099555','luis@mail.com','Calle 5','Manta','M','13001'),
(6,'Pedro','Rios','099666','pedro@mail.com','Calle 6','Loja','L','11001'),
(7,'Sofia','Castro','099777','sofia@mail.com','Calle 7','Ambato','T','18001'),
(8,'Diego','Salas','099888','diego@mail.com','Calle 8','Riobamba','C','06001'),
(9,'Elena','Torres','099999','elena@mail.com','Calle 9','Ibarra','I','10001'),
(10,'Miguel','Luna','098000','miguel@mail.com','Calle 10','Esmeraldas','E','08001');

INSERT INTO Products VALUES
(1,'Air Max',1,1,2024,120),
(2,'Ultraboost',2,1,2024,130),
(3,'Camiseta Puma',3,2,2023,40),
(4,'Short Nike',1,2,2023,35),
(5,'Gorra Adidas',2,3,2024,25),
(6,'Zapatilla Asics',8,6,2024,110),
(7,'Sudadera Reebok',4,2,2023,60),
(8,'Mochila Vans',10,3,2024,55),
(9,'Tenis Converse',9,1,2024,90),
(10,'Chaqueta UA',7,2,2023,85);

INSERT INTO Stocks VALUES
(1,1,20),(1,2,15),(2,3,30),(2,4,25),(3,5,40),
(3,6,10),(4,7,18),(5,8,22),(6,9,12),(7,10,16);

INSERT INTO Staffs VALUES
(1,'Administrador','Uno','admin1@mail.com','0991',1,1,NULL),
(2,'Administrador','Dos','admin2@mail.com','0992',1,2,1),
(3,'Vendedor','Uno','v1@mail.com','0993',1,3,1),
(4,'Cajero','Dos','v2@mail.com','0994',1,4,2),
(5,'Cajero','Tres','v3@mail.com','0995',1,5,2),
(6,'Vendedor','Cuatro','v4@mail.com','0996',1,6,3),
(7,'Asesor Comercial','Cinco','v5@mail.com','0997',1,7,3),
(8,'Vendedor','Seis','v6@mail.com','0998',1,8,4),
(9,'Vendedor','Siete','v7@mail.com','0999',1,9,4),
(10,'Vendedor','Ocho','v8@mail.com','0980',1,10,5);

INSERT INTO SystemUser VALUES
('U1','admin1','123','Admin',1),
('U2','admin2','123','Admin',2),
('U3','vend1','123','User',3),
('U4','vend2','123','User',4),
('U5','vend3','123','User',5),
('U6','vend4','123','User',6),
('U7','vend5','123','User',7),
('U8','vend6','123','User',8),
('U9','vend7','123','User',9),
('U10','vend8','123','User',10);

----------Causistica donde un cliente tenga varias ordenes------

INSERT INTO Orders VALUES
(1,1,1,'2025-01-01','2025-01-05','2025-01-03',1,3),
(2,1,1,'2025-01-10','2025-01-15','2025-01-12',1,3),
(3,2,1,'2025-01-05','2025-01-10','2025-01-08',2,4),
(4,3,1,'2025-01-07','2025-01-12','2025-01-10',3,5),
(5,4,1,'2025-01-08','2025-01-13','2025-01-11',4,6),
(6,5,1,'2025-01-09','2025-01-14','2025-01-12',5,7),
(7,6,1,'2025-01-11','2025-01-16','2025-01-14',6,8),
(8,7,1,'2025-01-12','2025-01-17','2025-01-15',7,9),
(9,8,1,'2025-01-13','2025-01-18','2025-01-16',8,10),
(10,9,1,'2025-01-14','2025-01-19','2025-01-17',9,10);

INSERT INTO Order_items VALUES
(1,1,1,2,120,0.10),
(1,2,3,1,40,0),
(2,1,1,1,120,0.05),
(2,2,5,2,25,0),
(3,1,2,1,130,0),
(4,1,4,2,35,0),
(5,1,6,1,110,0.10),
(6,1,7,1,60,0),
(7,1,8,1,55,0),
(8,1,9,2,90,0.15);

                --Confimamos que un cliente tenga algunas ordenes y repite productos----

SELECT c.first_name, o.order_id, p.product_name
FROM Orders o
JOIN Customers c ON o.customer_id = c.customer_id
JOIN Order_items oi ON o.order_id = oi.order_id
JOIN Products p ON oi.product_id = p.product_id
WHERE c.customer_id = 1;

-----------RF01 - Reporte de Ventas por Tienda y Rango de Fechas-------------

USE Ventas;
GO

DROP PROCEDURE IF EXISTS sp_ReporteVentasPorTienda;
GO

CREATE PROCEDURE sp_ReporteVentasPorTienda
    @FechaInicio DATE,
    @FechaFin DATE
AS
BEGIN
    SELECT 
        s.store_id,
        s.store_name,
        COUNT(DISTINCT o.order_id) AS total_ordenes,
        SUM(oi.quantity) AS total_unidades,
        SUM(oi.quantity * oi.list_price * (1 - oi.discount)) AS total_ventas
    FROM Orders o
    INNER JOIN Stores s ON o.store_id = s.store_id
    INNER JOIN Order_items oi ON o.order_id = oi.order_id
    WHERE o.order_date BETWEEN @FechaInicio AND @FechaFin
    GROUP BY s.store_id, s.store_name;
END;
GO

EXEC sp_ReporteVentasPorTienda '2025-01-01', '2025-01-31';

-------------------------RF02 - Clientes con Compras Superiores a un Monto-------------------
CREATE OR ALTER PROCEDURE Sp_HighValueCustomers
    @MinAmount DECIMAL(10,2)
AS
BEGIN
    SELECT 
        c.first_name + ' ' + c.last_name AS [Customer Name],
        c.email AS [Email],
        CAST(SUM(oi.quantity * oi.list_price * (1 - oi.discount)) AS DECIMAL(10,2)) AS [Total Spent]
    FROM Customers c
    JOIN Orders o ON c.customer_id = o.customer_id
    JOIN Order_items oi ON o.order_id = oi.order_id
    GROUP BY c.customer_id, c.first_name, c.last_name, c.email
    HAVING SUM(oi.quantity * oi.list_price * (1 - oi.discount)) > @MinAmount;
END;
GO

-----------------Verificacion----------------
use Ventas; 
GO
EXEC Sp_HighValueCustomers 100;
EXEC Sp_HighValueCustomers 300;
-----------RF03 Historial de Compras de un Cliente-----------
CREATE OR ALTER PROCEDURE sp_HistorialComprasCliente
    @CustomerID INT
AS
BEGIN
    SELECT
        o.order_id,
        o.order_date,
        p.product_name,
        oi.quantity,
        oi.list_price,
        oi.discount,
        (oi.quantity * oi.list_price * (1 - oi.discount)) AS subtotal
    FROM Orders o
    INNER JOIN Order_items oi ON o.order_id = oi.order_id
    INNER JOIN Products p ON oi.product_id = p.product_id
    WHERE o.customer_id = @CustomerID
    ORDER BY o.order_date;
END;
GO

use Ventas; 
GO
EXEC sp_HistorialComprasCliente 1;
-----RF04 - Registrar Orden Solo si Existe Stock Suficiente------
CREATE OR ALTER PROCEDURE Sp_RegisterOrderItemWithStock
    @OrderID INT,
    @ItemID INT,
    @ProductID INT,
    @StoreID INT,
    @Quantity INT,
    @Discount DECIMAL(4,2)
AS
BEGIN
    DECLARE @AvailableStock INT;
    DECLARE @CurrentPrice DECIMAL(10,2);
 
 
    SELECT @AvailableStock = quantity FROM Stocks WHERE product_id = @ProductID AND store_id = @StoreID;
    SELECT @CurrentPrice = list_price FROM Products WHERE product_id = @ProductID;
 
    IF @AvailableStock >= @Quantity
    BEGIN
        -- Insert into Order_items
        INSERT INTO Order_items (order_id, item_id, product_id, quantity, list_price, discount)
        VALUES (@OrderID, @ItemID, @ProductID, @Quantity, @CurrentPrice, @Discount);
 
        -- Update Stock
        UPDATE Stocks SET quantity = quantity - @Quantity 
        WHERE product_id = @ProductID AND store_id = @StoreID;
 
        PRINT 'Orden registrada correctamente';
    END
    ELSE
    BEGIN
        PRINT 'Stock insuficiente para realizar la venta';
    END
END;
GO

---------- Validamos stock actual-----
use Ventas; 
GO
SELECT * 
FROM Stocks
WHERE product_id = 1 AND store_id = 