use AdventureWorks2022
select * FROM HumanResources.Employee;
--
select * from Person.Person

--datos basicos empleados --sintaxsis
CREATE VIEW HumanResources.vw_EmpleadosBasicos
AS
SELECT e.BusinessEntityID AS Empleados_ID,--PODEMOS PONER SEUNONIMO
p.FirstName Nombre,
p.LastName Apellido ,
JobTitle Cargo,
e.HireDate AS Fecha_Contratacion --especifica por fecha contratacion
FROM HumanResources.Employee e
INNER JOIN Person.Person p
ON e.BusinessEntityID=p.BusinessEntityID

--ver vistas o listar
--palabras reservadas y schema ifd dan nombres y esquemas de 
SELECT name,SCHEMA_ID
from sys.views

--el resultadco nos muestra las vistas que hemosvi usado
--si queremos ver de forma detallada buscamos por nombre y eschema
SELECT s.name,v.name --la s y v son alias que se usan para identificar
from sys.views v
join sys.schemas s ON   --VALORAR QUE EL ESChEMA Y ID SEA MISMO,s es el alias
v.schema_id= s.schema_id  
--para buscarf de sforma mas dettallada
select*FROM HumanResources.vw_EmpleadosBasicos
DROP view HumanResources.vw_EmpleadosBasicos
select * from HumanResources.Department
--definicion de vista PALABFRA RESERVADA EXEC
--nos da la informacion referentes a la vista

EXEC sp_help--para que nos de ayuda
'HumanResources.vw_EmpleadosBasicos'
--mejorar vista con lo sclikentes y sus pedidos
CREATE VIEW Sales.vw_ClientesyPedidos
AS
SELECT
c.CustomerID, --los datso que que que remos consultar
p.FirstName,
p.LastName,
soh.SalesOrderID,
soh.OrderDate,
soh.Comment
FROM Sales.Customer c --de la tabla   Sales.Customer
LEFT JOIN Person.Person p   --de derecha a izuierda
on c.PersonID=p.BusinessEntityID
INNER JOIN Sales.SalesOrderHeader soh
ON c.CustomerID=soh.CustomerID;
--para ver
select * from Sales.vw_ClientesyPedidos

--resumen de ventas por productos
CREATE VIEW Sales.vw_VentasProducto
AS
SELECT
P.ProductID,
p.Name AS nombre,
sum(s.OrderQty) AS suma,
sum(s.lineTotal) as sumaLinea-- ver la orden y que sume las cantidades
from Sales.SalesOrderDetail s
INNER JOIN Production.Product p
on s.ProductID=p.ProductID	
GROUP BY p.ProductID,p.Name--AGRUPAMOS LOS VALORES 
drop view  Sales.vw_VentasProducto -- borramos la tabla
--para ver 
select * from Sales.vw_VentasProducto

--Ventas por año--
CREATE VIEW Sales.vw_VentasPoraño
AS
SELECT
P.OrderDate,
p.Name AS nombre,
sum(s.OrderQty) AS suma,
sum(s.lineTotal) as sumaLinea-- ver la orden y que sume las cantidades
from Sales.SalesOrderDate s
INNER JOIN Production.Product p
on s.ProductID=p.ProductID	
GROUP BY p.ProductID,p.Name