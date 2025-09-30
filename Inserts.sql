-- DML
USE G04;

-- Inserciones en la tabla Producto
INSERT INTO Producto (id_producto, marca, precio_venta, es_devolvible, nombre, tipo, stock) VALUES
(1, 'Kendall', 4.00, 1, 'Grasa Kendall de 1 libra', 'Lubricante',50),
(2, 'Kendall', 15.00, 1, 'Grasa Kendall de 4 libras', 'Lubricante',80),
(3, 'NTN', 23.00, 1, 'Ruliman NTN 1150020', 'Rodamiento', 90),
(4, 'ACDelco', 3.00, 0, 'Bujía ACDelco', 'Repuesto',80),
(5, 'Motocraft', 4.00, 0, 'Bujía Motocraft para buses', 'Repuesto',100),
(6, 'Kenn Master', 2.00, 0, 'Agua destilada Kenn Master', 'Batería',86),
(7, 'AB', 15.00, 1, 'Juego de pastillas de freno AB', 'Freno',74),
(8, 'NGK', 3.00, 0, 'Bujía NGK', 'Repuesto',74),
(9, 'ABRO', 5.00, 1, 'Limpiador de Carburador ABRO', 'Químico',85),
(10, 'WAGNER', 3.00, 1, 'Líquido de freno WAGNER', 'Químico',86),
(11, 'Cyclo', 3.00, 1, 'Silicone Cyclo', 'Químico',95),
(12, 'DMR POWER', 2.00, 0, 'Agua acidulada para baterías', 'Batería',102),
(13, 'Permatex', 3.00, 1, 'Silicone Permatex', 'Químico',150),
(14, 'SKF', 8.00, 1, 'Grasa SKF', 'Lubricante',69),
(15, 'Castrol', 10.00, 1, 'Aceite Castrol', 'Lubricante',75);

-- Inserciones en la tabla Proveedor
INSERT INTO Proveedor (razon_social, direccion, telefono, correo) VALUES
('LHENRIQUEZ', 'Av. Juan Tanca Marengo y Rodrigo Chávez', '0992313206', 'infolh@lhenriques.com'),
('EGAR S.A.', 'Aguirre 1602 y García Moreno', '0999440749', NULL),
('SERVIFRENO', 'Ayacucho 4107 entre 13va. y 14va', '0999440741', 'info@servifreno.com'),
('HIVIMAR', 'Av. Juan Tanca Marengo Km 2.5 y Agustín Freire', '0999440742', 'proteccion@hivimar.com'),
('Autopartes del Litoral', 'Los Rios 2056 Capitan Najera', '0999440743', NULL),
('Repuestos Lopez', 'Calle Comercio 123', '0999440744', 'contacto@repuestoslopez.com'),
('Frenos y Más', 'Av. del Taller 456', '0999440745', 'ventas@frenosymas.com'),
('Lubricantes Premium', 'Av. Calidad 789', '0999440746', 'info@lubricantespremium.com'),
('Repuestos Rápidos', 'Av. Velocidad 101', '0999440747', 'soporte@repuestosrapidos.com'),
('Partes del Motor', 'Calle Potencia 202', '0999440748', 'motor@partes.com'),
('AutoRepuestos SA', 'Av. Autos 303', '0999440721', 'info@autorepuestossa.com'),
('Repuestos Gálvez', 'Calle Centro 404', '0999440722', 'ventas@repuestosgalvez.com'),
('Frenos Castillo', 'Av. Freno 505', '0999440723', 'soporte@frenoscastillo.com'),
('Baterías y Más', 'Calle Energía 606', '0999440724', 'contacto@bateriasymas.com'),
('Partes Seguras', 'Av. Seguridad 707', '0999440725', 'info@partesseguras.com');

-- Inserciones en la tabla Reparacion
INSERT INTO Reparacion (id_reparacion, costo, referencia, descripcion) VALUES
(1, 5.00, '2131', 'R. de zapatas'),
(2, 20.00, '4311', 'R. de zapatas'),
(3, 20.00, '4515', 'R. de zapatas'),
(4, 20.00, 'Mercedes6', 'R. de zapatas'),
(5, 25.00, 'Mercedes9', 'R. de zapatas'),
(6, 50.00, 'FRASLEE', 'R. de discos de embrague'),
(7, 30.00, '12pulgadas', 'R. de discos de embrague'),
(8, 15.00, 'Toyota', 'R. de discos de embrague'),
(9, 30.00, 'Ford', 'R. de discos de embrague'),
(10, 10.00, 'Pequenos', 'R. de discos de embrague');

-- Inserciones en la tabla Cliente
INSERT INTO Cliente (cedula, nombre, apellido, telefono, direccion) VALUES
('0912345678', 'Juan', 'Pérez', '0998765432', 'Cdla. Alborada, Mz. 123'),
('0923456789', 'María', 'Gómez', '0987654321', 'Cdla. Los Ceibos, Mz. 45'),
('0934567890', 'Carlos', 'Ramírez', '0976543210', 'Kennedy Norte, Edificio A'),
('0945678901', 'Ana', 'López', '0965432109', 'Urdesa, Calle Primera'),
('0956789012', 'Luis', 'Martínez', '0954321098', 'Via a la Costa, Urb. Bosques'),
('0967890123', 'Elena', 'Jiménez', '0943210987', 'Miraflores, Casa 12'),
('0978901234', 'Pedro', 'Vera', '0932109876', 'Puerto Azul, Km 5.5'),
('0989012345', 'Sofía', 'Andrade', '0921098765', 'La Puntilla, Samborondón'),
('0990123456', 'Diego', 'Palacios', '0910987654', 'Urdenor 2, Mz. B'),
('0911234567', 'Gabriela', 'Ortiz', '0998765433', 'Cdla. Kennedy, Torre C'),
('0922233445', 'Rosa', 'Navarro', '0998765434', 'Cdla. Guayacanes, Mz. D'),
('0933344556', 'José', 'Cordero', '0987654322', 'Cdla. Miraflores, Casa 22'),
('0944455667', 'Daniela', 'Paredes', '0976543211', 'Cdla. La Alborada, Mz. 19'),
('0955566778', 'Javier', 'Castro', '0965432110', 'Cdla. Samanes, Villa 45'),
('0966677889', 'Cristina', 'Ríos', '0954321099', 'Cdla. Los Esteros, Bloque 3');

-- Inserciones en la tabla Empleado
INSERT INTO Empleado (cedula, nombre, esAdmin, esTecnico) VALUES
('0812345678', 'Alberto', 1, 1),
('0823456789', 'Mónica', 0, 1),
('0834567890', 'Roberto', 1, 0),
('0845678901', 'Andrea', 1, 1),
('0856789012', 'Esteban', 0, 1),
('0867890123', 'Liliana', 0, 0),
('0878901234', 'Fernando', 1, 0),
('0889012345', 'Carla', 1, 1),
('0890123456', 'Pablo', 0, 1),
('0811234567', 'Diana', 0, 1);

-- Inserciones en la tabla Pedido
INSERT INTO Pedido (id_pedido, id_producto, razon_social, precio_total, fecha_pedido, cantidad, descuento) VALUES
(1, 1, 'LHENRIQUEZ', 40.00, '2025-01-10', 10, 0.00),
(2, 2, 'EGAR S.A.', 60.00, '2025-01-11', 4, 0.00),
(3, 3, 'SERVIFRENO', 69.00, '2025-01-12', 3, 0.00),
(4, 4, 'HIVIMAR', 12.00, '2025-01-13', 4, 0.00),
(5, 5, 'Autopartes del Litoral', 16.00, '2025-01-14', 4, 0.00),
(6, 6, 'Repuestos Lopez', 6.00, '2025-01-15', 3, 0.00),
(7, 7, 'Frenos y Más', 150.00, '2025-01-16', 10, 0.00),
(8, 8, 'Lubricantes Premium', 24.00, '2025-01-17', 8, 0.00),
(9, 9, 'Repuestos Rápidos', 45.00, '2025-01-18', 9, 0.00),
(10, 10, 'Partes del Motor', 30.00, '2025-01-19', 10, 0.00),
(11, 11, 'AutoRepuestos SA', 33.00, '2025-01-12', 11, 0.00),
(12, 12, 'Repuestos Gálvez', 24.00, '2025-01-12', 12, 0.00),
(13, 13, 'Frenos Castillo', 39.00, '2025-01-12', 13, 0.00),
(14, 14, 'Baterías y Más', 112.00, '2025-01-12', 14, 0.00),
(15, 15, 'Partes Seguras', 150.00, '2025-01-12', 15, 0.00);

-- Inserciones en la tabla Cheque
INSERT INTO Cheque (id_cheque, id_pedido, banco, estado, monto, fecha_emisión, fecha_cobro) VALUES
(1, 1, 'Banco Pichincha', 'Emitido', 25.00, '2025-01-10', '2025-01-15'),
(2, 1, 'Banco Pichincha', 'Emitido', 15.00, '2025-01-10', '2025-01-15'),
(3, 2, 'Banco Guayaquil', 'Cobrado', 30.00, '2025-01-11', '2025-01-16'),
(4, 2, 'Banco Guayaquil', 'Cobrado', 30.00, '2025-01-11', '2025-01-16'),
(5, 3, 'Banco del Pacífico', 'Emitido', 35.00, '2025-01-12', '2025-01-17'),
(6, 3, 'Banco del Pacífico', 'Emitido', 34.00, '2025-01-12', '2025-01-17'),
(7, 4, 'Produbanco', 'Anulado', 12.00, '2025-01-13', NULL),
(8, 4, 'Produbanco', 'Emitido', 12.00, '2025-01-16', '2025-01-16'),
(9, 5, 'Banco Internacional', 'Emitido', 10.00, '2025-01-14', '2025-01-19'),
(10, 5, 'Banco Internacional', 'Emitido', 6.00, '2025-01-14', '2025-01-19'),
(11, 6, 'Coop. JEP', 'Emitido', 6.00, '2025-01-15', '2025-01-20'),
(12, 7, 'Banco Bolivariano', 'Cobrado', 75.00, '2025-01-16', '2025-01-21'),
(13, 7, 'Banco Bolivariano', 'Cobrado', 75.00, '2025-01-16', '2025-01-21'),
(14, 8, 'Banco Produbanco', 'Emitido', 12.00, '2025-01-17', '2025-01-22'),
(15, 8, 'Banco Produbanco', 'Emitido', 12.00, '2025-01-17', '2025-01-22'),
(16, 9, 'Banco Loja', 'Emitido', 25.00, '2025-01-18', '2025-01-23'),
(17, 9, 'Banco Loja', 'Emitido', 20.00, '2025-01-18', '2025-01-23'),
(18, 10, 'Banco Machala', 'Cobrado', 15.00, '2025-01-19', '2025-01-24'),
(19, 10, 'Banco Machala', 'Cobrado', 15.00, '2025-01-19', '2025-01-24'),
(20, 11, 'Banco Pichincha', 'Emitido', 16.50, '2025-01-12', '2025-01-12'),
(21, 11, 'Banco Pichincha', 'Emitido', 16.50, '2025-01-12', '2025-01-13'),
(22, 12, 'Banco Guayaquil', 'Cobrado', 12.00, '2025-01-12', '2025-01-14'),
(23, 12, 'Banco Guayaquil', 'Cobrado', 12.00, '2025-01-12', '2025-01-14'),
(24, 13, 'Banco del Pacífico', 'Emitido', 19.50, '2025-01-12', '2025-01-16'),
(25, 13, 'Banco del Pacífico', 'Emitido', 19.50, '2025-01-12', '2025-01-16'),
(26, 14, 'Produbanco', 'Emitido', 56.00, '2025-01-12', '2025-01-12'),
(27, 14, 'Produbanco', 'Emitido', 56.00, '2025-01-12', '2025-01-16'),
(28, 15, 'Banco Internacional', 'Cobrado', 75.00, '2025-01-12', '2025-01-12'),
(29, 15, 'Banco Internacional', 'Cobrado', 75.00, '2025-01-12', '2025-01-12');

-- Inserciones en la tabla Facturacion
INSERT INTO Facturacion (id_factura, cedula_cliente, cedula_empleado, metodo_de_pago, monto_final, fecha, descuento, tipo) VALUES
(1, '0912345678', '0812345678', 'Efectivo', 100.00, '2025-01-09', 0.00, 'Producto'),
(2, '0912345678', '0812345678', 'Crédito', 5.00, '2025-01-11', 0.00, 'Reparación'), 
(3, '0923456789', '0834567890', 'Débito', 218.50, '2025-01-12', 0.05, 'Producto'),
(4, '0923456789', '0845678901', 'Efectivo', 117.8, '2025-01-13', 0.05, 'Producto'),
(5, '0934567890', '0834567890', 'Cheque', 20.00, '2025-01-14', 0.00, 'Reparación'),
(6, '0934567890', '0834567890', 'Débito', 90.00, '2025-01-15', 0.00, 'Producto'), 
(7, '0945678901', '0845678901', 'Efectivo', 20.00, '2025-01-16', 0.00, 'Reparación'), 
(8, '0945678901', '0845678901', 'Crédito', 20.00, '2025-01-17', 0.00, 'Producto'), 
(9, '0956789012', '0878901234', 'Cheque', 90.00, '2025-01-18', 0.00, 'Producto'),
(10, '0956789012', '0878901234', 'Débito', 20.00, '2025-01-19', 0.00, 'Reparación'),
(11, '0967890123', '0834567890', 'Efectivo', 60.00, '2025-01-20', 0.00, 'Producto'),
(12, '0967890123', '0834567890', 'Crédito', 25.00, '2025-01-21', 0.00, 'Reparación'),
(13, '0978901234', '0878901234', 'Cheque', 232.50, '2025-01-22', 0.07, 'Producto'),
(14, '0978901234', '0878901234', 'Débito', 50.00, '2025-01-23', 0.00, 'Reparación'),
(15, '0989012345', '0834567890', 'Efectivo', 75.00, '2025-01-24', 0.00, 'Producto'),
(16, '0989012345', '0834567890', 'Crédito', 30.00, '2025-01-25', 0.00, 'Reparación'),
(17, '0990123456', '0845678901', 'Cheque', 228.00, '2025-01-26', 0.05, 'Producto'),
(18, '0990123456', '0889012345', 'Débito', 190.00, '2025-01-27', 0.05, 'Producto'),
(19, '0911234567', '0889012345', 'Efectivo', 80.00, '2025-01-28', 0.00, 'Producto'),
(20, '0911234567', '0878901234', 'Crédito', 15.00, '2025-01-29', 0.00, 'Reparación'),
(21, '0922233445', '0845678901', 'Efectivo', 90.00, '2025-01-30', 0.00, 'Producto'),
(22, '0933344556', '0812345678', 'Débito', 90.00, '2025-01-31',0.00, 'Producto'),
(23, '0944455667', '0812345678', 'Crédito', 30.00, '2025-02-01', 0.00, 'Reparación'),
(24, '0955566778', '0845678901', 'Efectivo', 114.00, '2025-02-02', 0.05, 'Producto'),
(25, '0966677889', '0812345678', 'Cheque', 10.00, '2025-02-03', 0.00, 'Reparación');



-- Inserciones en la tabla DetalleFactura
INSERT INTO DetalleProducto(id_factura, id_producto, precio_unitario, cantidad) VALUES
(1, 1, 4.00, 10),
(1, 2, 15.00, 4),
(3, 4, 3.00, 50),
(3, 5, 4.00, 20),
(4, 6, 2.00, 62),
(6, 8, 3.00, 30),
(8, 10, 3.00, 20),
(9, 11, 3.00, 30),
(11, 13, 3.00, 20),
(13, 15, 10.00, 25),
(15, 2, 15.00, 5),
(17, 4, 3.00, 80),
(18, 5, 4.00, 50),
(19, 6, 2.00, 40),
(21, 8, 3.00, 30),
(22, 9, 5.00, 18),
(24, 11, 3.00, 40);

-- Inserciones en la tabla DetalleReparacion
INSERT INTO DetalleReparacion (id_factura, id_reparacion, cedula_empleado, precio) VALUES
(2, 1, '0823456789', 5.00),
(5, 2, '0856789012', 20.00),
(7, 3, '0812345678', 20.00),
(10, 4, '0845678901', 20.00),
(12, 5, '0856789012', 25.00),
(14, 6, '0812345678', 50.00),
(16, 7, '0889012345', 30.00),
(20, 8, '0856789012', 15.00),
(23, 9, '0812345678', 30.00),
(25, 10, '0890123456', 10.00);

-- Inserciones en la tabla Devolucion
INSERT INTO Devolucion (id_devolucion, fecha, valor) VALUES
(1, '2025-01-15', 40.00),
(2, '2025-01-20', 9.5),
(3, '2025-01-15', 0.00),
(4, '2025-01-15', 0.00),
(5, '2025-02-05', 30.00),
(6, '2025-02-10', 6.00),
(7, '2025-02-15', 27.9),
(8, '2025-02-20', 60),
(9, '2025-01-15', 0.00),
(10, '2025-03-01', 91.2),
(11, '2025-03-01', 5.01),
(12, '2025-03-01', 5.00),
(13, '2025-03-01', 2.85);

-- Inserciones en la tabla Detalle de Devolucion
INSERT INTO DetalleDevolucion (id_devolucion, id_producto, id_factura, motivo, estado, cantidad) VALUES
(1, 1, 1, 'Producto defectuoso', 'Aceptado', 10),
(2, 6, 4, 'Producto defectuoso', 'Aceptado', 5),
(3, 4, 3, 'No aplica para devolución', 'Rechazado', 3),
(4, 10, 8, 'No aplica para devolución', 'Rechazado', 15),
(5, 11, 9, 'Producto defectuoso', 'Pendiente', 10),
(6, 13, 11, 'Mal funcionamiento', 'Aceptado', 2),
(7, 15, 13, 'Producto defectuoso', 'Aceptado', 3),
(8, 2, 15, 'Producto defectuoso', 'Aceptado', 4),
(9, 4, 17, 'No aplica para devolución', 'Rechazado', 5),
(10, 7, 20, 'Producto defectuoso', 'Aceptado', 5),
(11, 10, 23, 'Producto defectuoso', 'Aceptado', 1),
(12, 9, 22, 'Daño por transporte', 'Aceptado', 1),
(13, 11, 24, 'Daño por transporte', 'Aceptado', 1);

