-- DDL
CREATE DATABASE G04;
USE G04;

CREATE TABLE Cliente (
    cedula CHAR(10), -- Primary Key
    nombre VARCHAR(50),
    apellido VARCHAR(50),
    telefono CHAR(10),
    direccion VARCHAR(100)
);

CREATE TABLE Empleado (
    cedula CHAR(10), -- Primary Key
    nombre VARCHAR(50),
    esAdmin BOOLEAN,
    esTecnico BOOLEAN
);

CREATE TABLE Producto (
    id_producto INT, -- Primary Key
    marca VARCHAR(20),
    precio_venta DOUBLE(10,2),
    es_devolvible BOOLEAN,
    nombre VARCHAR(50),
    tipo VARCHAR(10),
    stock INT
);

CREATE TABLE Proveedor (
    razon_social VARCHAR(25), -- Primary Key
    direccion VARCHAR(100),
    telefono CHAR(10),
    correo VARCHAR(100)
);

CREATE TABLE Pedido (
    id_pedido INT, -- Primary Key
    id_producto INT, -- Foreign Key
    razon_social VARCHAR(25), -- Foreign Key
    precio_total DOUBLE(10,2),
    fecha_pedido DATE,
    cantidad INT,
    descuento DOUBLE(10,2)  -- Puede ser 0% de descuento
);

CREATE TABLE Facturacion (
    id_factura INT, -- Primary Key
    cedula_cliente CHAR(10), -- Foreign Key
	cedula_empleado CHAR(10), -- Foreign Key
    metodo_de_pago ENUM('Efectivo', 'Débito', 'Crédito', 'Cheque'),
    monto_final DOUBLE(10,2),
    fecha TIMESTAMP,
    descuento DOUBLE(10,2), -- Puede ser 0% de descuento
    tipo ENUM('Reparación', 'Producto')
);

CREATE TABLE DetalleProducto (
    id_factura INT, -- Primary Key / Foreign Key
    id_producto INT, -- Primary Key / Foreign Key
    precio_unitario DOUBLE(10,2),
    cantidad INT
);

CREATE TABLE Reparacion (
    id_reparacion INT, -- Primary Key
    costo DOUBLE(10,2),
    referencia CHAR(36),
    descripcion VARCHAR(250)
);

CREATE TABLE DetalleReparacion (
    id_factura INT, -- Primary Key / Foreign Key
    id_reparacion INT, -- Primary Key / Foreign Key
    cedula_empleado CHAR(10), -- Foreign Key
    precio DOUBLE(10,2)
);

CREATE TABLE Devolucion (
    id_devolucion INT, -- Primary Key 
    fecha DATE,
    valor DOUBLE(10,2)
);

CREATE TABLE DetalleDevolucion (
    id_devolucion INT, -- Primary Key / Foreign Key
    id_producto INT, -- Primary Key / Foreign Key
    id_factura INT, -- Foreign key
    motivo VARCHAR(50),
    estado ENUM('Aceptado', 'Rechazado', 'Pendiente'),
    cantidad INT
);

CREATE TABLE Cheque (
    id_cheque INT, -- Primary Key
    id_pedido INT, -- Foreign Key
    banco VARCHAR(30),
    estado ENUM('Emitido', 'Cobrado', 'Rechazado', 'Anulado'),
    monto DOUBLE(10,2),
    fecha_emisión DATE,
    fecha_cobro DATE    
);


