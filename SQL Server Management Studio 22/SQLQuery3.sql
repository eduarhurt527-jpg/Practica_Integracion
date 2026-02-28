--base de datod
create database MiEmpresa;
use MiEmpresa;
--crear tabla con un apk
create table empleados(NUI_emp int primary key,
nom_emp varchar(100)not null,
apll_emp varchar(100)not null,
Cargo varchar(50)not null,
F_naci date,
e_mail varchar(200),
tel_emp int not null);
---llenar con codigi
INSERT INTO empleados(NUI_emp,
nom_emp,
apll_emp,
Cargo,F_naci,e_mail,tel_emp
) values     (0803511534,'JULIO',
'GARCES',
'GERENTE',
'12-08-1989',
'garces@234',
'0987650327');
SELECT * FROM empleados --selecccionamos todos los parametros

select NUI_emp,nom_emp,apll_emp ,F_naci from empleados where NUI_emp=0803511534;
select  * from empleados where nom_emp='Eduardo';
