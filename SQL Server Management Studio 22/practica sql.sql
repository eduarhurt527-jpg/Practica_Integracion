--SQL ES UN SISTEMA DE GESTION DE BASE DE DATOS DE BASESS DE DATSO RELACIONALES  QUE PERMITE GESTIONAR ALMACENAR GRANDES VOLUMENES DE BASES DDE DATSO  MUY USADOS PARA APLICACIONES Y SXERVICIOS EMPRESARIALES0
--POSGRET,MY SQL,WORPRES
--PARTICULARIDAD TIEEN IN CLUIDO UJJN LENGUAJE DE PROGRAMACION LLAMADO (T SQL)
--ES ORIENTADO A OBJETOS SE PUEDE
--POO EN SQL ES:GESTIONAR Y MANIPULAR OBJETOS Y DATOS 
--A QUE LLAMAMOS  OBJETOS :TABLAS :BASES DE DATSO :TUJPLAS (RELACIONES),VISTAS,PROCESOS,FUNCIONS,TRIGGERS;TODO AQUELLO QUE PERMITE ALMACENAR LOS DATOS
-- SE PUEDE USAR ETRUCTURAS DE CONTRFL :SON ESTRUCTURAS DE COINTROIL CONDICIONALES :WHILE,ELSE
--TIPOS DE SENTENCIA :HAY 2
--LENGUAJE QUE PERMITE MANIPULAS OBJETOS Y PRTOR PARAF DATOS (DDL):LENGUAJE DE DEFINICOIN DE DATOS
--DDL:ESTAS SINTAXIS SIRVE PARA GESTIONAR OBJETOS 100 %::CREACION DE TABLA
--PALABRAS RFESERVADAS USADS EN DDL SON:(CREATE,ALTER,DROP.EXECT,EXEQUIUT):CREACION ,MODIFICACION,ELIMINACION,EJECUCION)
--se puede hacer una conexion remota a nuestra servidor
--estos espacios puevicios pueden estar en la nuve como los servicios cloud
create database Nomina;
--sio no deja corres nuestra base se pone el siguiente comando
use master;
--Permite que toda la minstancia en sql funcione es la base principal del sistema .contiene la cpnfiguracion del sistema
create database Nomina;
create table prueba(prueca_id int primary key not null,prueba_nombre varchar(50)not null)
--agregar campo

alter table prueba
add aobservaciones varxhar (50)not null

alter table prueba
alter column observacion varchar(20)not null
--si queremos eliminar columna
alter table pru=''eba
drop column observacion
--eliminar tabla
drop table prueba
--para borrar based de datos
drop database Nomina
create view;
 
--gestionar y manipúlar datso se usan (dml)lenguaje de manipulacion de datos:este tipos de sintaxis sirve para manipular datos o informacion
--delete,insert,adddate,deletefrom:borar,registros,
--consultar
select*from emplo where  ci'' 
--insertar regijstros
insert into employee(ci birt_date,firts_name,last_name,gender,hire_date,correo)
values('0803511534','rogers furt','Pepito Gonzales')
Update employees
--Eliminacion de basessx de datso
Delete from employee where ci='1723415613'