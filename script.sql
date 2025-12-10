-- EXAMEN MYSQL POR NICOLE ARIAS 

-- 1. Creación de tabla Pedido --
-- Para que exista cliente debe primero existir persona
CREATE TABLE IF NOT EXISTS Persona(
id_persona int not null primary key auto_increment,
nombre_completo varchar(50) not null,
correo_electronico varchar(50),
direccion varchar(50) not null,
telefono varchar(50) not null);

-- Inserción de datos a persona
INSERT INTO Persona (nombre_completo, correo_electronico, direccion, telefono) VALUES
('Juan Pérez', 'juan1@gmail.com', 'Calle 1', '1111111'),
('María Gómez', 'maria2@gmail.com', 'Calle 2', '2222222'),
('Carlos Ruiz', 'carlos3@gmail.com', 'Calle 3', '3333333'),
('Ana Torres', 'ana4@gmail.com', 'Calle 4', '4444444'),
('Pedro Morales', 'pedro5@gmail.com', 'Calle 5', '5555555'),
('Lucía Fernández', 'lucia6@gmail.com', 'Calle 6', '6666666'),
('Roberto Díaz', 'roberto7@gmail.com', 'Calle 7', '7777777'),
('Sofía Herrera', 'sofia8@gmail.com', 'Calle 8', '8888888'),
('Miguel Rojas', 'miguel9@gmail.com', 'Calle 9', '9999999'),
('Elena López', 'elena10@gmail.com', 'Calle 10', '10101010');

CREATE TABLE IF NOT EXISTS Cliente(
id_cliente int not null primary key auto_increment,
id_persona int not null,
foreign key (id_persona) references Persona(id_persona));

-- Inserción de datos a cliente
INSERT INTO Cliente (id_persona) VALUES
(1),(2),(3),(4),(5),(6),(7),(8);

-- Esta es la tabla pedido
CREATE TABLE IF NOT EXISTS Pedido(
id_pedido int not null primary key auto_increment,
id_cliente int not null,
fecha_pedido datetime,
metodo_pago varchar(50) not null,
estado enum ('pendiente','preparacion','entregado', 'cancelado'),
total DECIMAL (10,2),
foreign key (id_cliente) references Cliente(id_cliente));

-- Inserción de datos a pedido
INSERT INTO Pedido (id_cliente, fecha_pedido, metodo_pago, estado, total()) VALUES
(1,NOW(),'tarjeta','pendiente', 15.000),
(2,NOW(),'tarjeta','preparacion', 22.000),
(5,NOW(),'efectivo','cancelado', 48.000),
(6,NOW(),'efectivo','entregado', 73.000),
(8,NOW(),'tarjeta','pendiente', 57.000);

--2. Creación de Tabla Intermedia
/* Para que exista una tabla intermedia deben existir primeramente las tablas involucradas.
En este caso, la tabla pedido fue creada en la línea 18, ahora se crea la tabla Pizza*/

CREATE TABLE IF NOT EXISTS Pizza(
id_pizza int not null primary key auto_increment,
nombre_pizza varchar(50),
precio double);

INSERT INTO Pizza (pizza, precio) VALUES
('Pizza Margarita', 8.00),
('Pizza Hawaina', 6.50),
('Pizza Carnes', 4.00),
('Pizza Veggie', 10.00),
('Pizza ', 3.50),
('Pizza Extra Queso', 13.50),
('Pizza', 5.00),
('Wrap Pollo', 8.00),
('Empanada', 9.50),
('Papas ', 10.00);

--Inserción de datos a Pizza


-- Esta es la tabla intermedia
CREATE TABLE IF NOT EXISTS Pedido_Pizza(
id_pedidopizza int not null primary key auto_increment,
id_pedido int not null,
id_pizza int not null,
cantidad int not null,
foreign key (id_pedido) references Pedido(id_pedido),
foreign key (id_pizza) references Pizza(id_pizza)
);


--3. Consulta: Resumen del pedido de los clientes
SELECT * FROM Pedido ped 
LEFT JOIN Cliente cl ON ped.id_cliente = cl.id_cliente 
LEFT JOIN Persona per ON cl.id_persona = per.id_persona
/*nombre_completo, id_pedido, total, estado*/

--4. Consulta: Pedidos por rango


--5. Consulta: Resumen del pedido según el método de pago


--6. Consulta: Clientes frecuentes

