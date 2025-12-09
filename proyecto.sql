create database Empresa_miniatura;
use Empresa_miniatura;
create table clientes(
	IDcliente int   AUTO_INCREMENT primary key,
    Nombre varchar(100) not null,
    RFC varchar(100) not null,
    Direccion_fiscal varchar(100)not null,
    Dirreciones  varchar(100) not null,
    Saldo int not null,
    Credito int not null
);
create table pedido(
	Lista_Articulos varchar(100) not null,
	Vendedor varchar(100)not null,
	Estatus varchar(100)not null,
    Fecha_compra date,
    Fecha_envio date,
    Total int not null
);
create table Articulos(
	id_Articulos int  auto_increment primary key,
	Cantidad_Existencia int not null,
	Costo int not null,
	Precio_Venta int not null,
	Descuento int not null,
	Nombre varchar(100)  not null,
	Descripcion varchar(100) not null,
    Fabrica_origen varchar(100) not null
);
create table Fabrica(
Id_fabrica int auto_increment primary key,
Telefono varchar(10),
Encargado_Fabrica varchar(100)
);
drop table Fabrica;
alter table Fabrica add column horario int ;
alter table Clientes modify column Nombre varchar(150);
alter table clientes modify column RFC varchar(50);
-- comando dml
insert into clientes (Nombre,RFC,Direccion_fiscal ,Dirreciones,Saldo,Credito) values 
	('cristian','kuccc060913cak','Avenida rosario','colinia samula',200,500);
insert into clientes (Nombre,RFC,Direccion_fiscal ,Dirreciones,Saldo,Credito) values 
	('alejandro','alec05451cak','Avenida camoeche','miguel hidalgo ',500,300);
update clientes 
set Direccion_fiscal='Avenida campeche'
where IDcliente=2;	
select * from clientes;

