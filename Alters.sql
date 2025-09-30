-- DDL
USE G04;

ALTER TABLE Cliente
ADD CONSTRAINT PK_Cliente_Ce PRIMARY KEY (cedula),
ADD CONSTRAINT NN_Cliente_Nombre_Ce  CHECK (nombre IS NOT NULL),
ADD CONSTRAINT NN_Cliente_Apellido_Ce  CHECK (apellido IS NOT NULL);

ALTER TABLE Empleado
ADD CONSTRAINT PK_Empleado_Eo PRIMARY KEY (cedula),
ADD CONSTRAINT CHK_EsAdmin_Eo CHECK (esAdmin IN (0, 1)),
ADD CONSTRAINT CHK_EsTecnico_Eo CHECK (esTecnico IN (0, 1));

ALTER TABLE Producto
MODIFY COLUMN id_producto INT AUTO_INCREMENT PRIMARY KEY,
ADD CONSTRAINT NN_PrecioVenta_Po CHECK (precio_venta > 0),
ADD CONSTRAINT NN_Producto_Nombre_Po CHECK (nombre IS NOT NULL),
ADD CONSTRAINT CHK_EsDevolvible_Po CHECK (es_devolvible IN (0, 1)),
ADD CONSTRAINT CHK_Stack_Po CHECK (stock >=0),
MODIFY stock INT DEFAULT 0;

ALTER TABLE Proveedor
ADD CONSTRAINT PK_Proveedor_Pr PRIMARY KEY (razon_social),
ADD CONSTRAINT UNQ_Proveedor_Correo_Pr UNIQUE (correo);

ALTER TABLE Reparacion
MODIFY COLUMN id_reparacion INT AUTO_INCREMENT PRIMARY KEY,
ADD CONSTRAINT CHK_Costo_Rn CHECK (costo > 0);

ALTER TABLE Devolucion
MODIFY COLUMN id_devolucion INT AUTO_INCREMENT PRIMARY KEY,
ADD CONSTRAINT NN_Devolucion_Fecha_Dn CHECK (fecha IS NOT NULL),
ADD CONSTRAINT NN_Devolucion_Valor_Dn CHECK (valor IS NOT NULL);

ALTER TABLE Pedido
MODIFY COLUMN id_pedido INT AUTO_INCREMENT PRIMARY KEY,
ADD CONSTRAINT FK_Pedido_Producto_Pd FOREIGN KEY (id_producto) REFERENCES Producto(id_producto),
ADD CONSTRAINT FK_Pedido_Proveedor_Pd FOREIGN KEY (razon_social) REFERENCES Proveedor(razon_social),
ADD CONSTRAINT CHK_PrecioTotal_Pd CHECK (precio_total > 0),
ADD CONSTRAINT CHK_Cantidad_Pd CHECK (cantidad > 0),
ADD CONSTRAINT NN_FechaPedido_Pd CHECK (fecha_pedido IS NOT NULL),
ADD CONSTRAINT NN_id_producto_Pd CHECK (id_producto IS NOT NULL),
ADD CONSTRAINT NN_razon_social_Pd CHECK (razon_social IS NOT NULL),
MODIFY descuento DOUBLE(10,2) DEFAULT 0.00;

ALTER TABLE Cheque
ADD CONSTRAINT PK_Cheque_Cq PRIMARY KEY (id_cheque),
ADD CONSTRAINT FK_Cheque_Pedido_Cq FOREIGN KEY (id_pedido) REFERENCES Pedido(id_pedido),
ADD CONSTRAINT NN_Banco_Cq CHECK (banco IS NOT NULL),
ADD CONSTRAINT NN_Estado_Cq CHECK (estado IS NOT NULL),
ADD CONSTRAINT NN_Monto_Cq CHECK (monto IS NOT NULL),
ADD CONSTRAINT NN_id_pedido_Cq CHECK (id_pedido IS NOT NULL),
ADD CONSTRAINT NN_FechaEmision_Cq CHECK (fecha_emisión IS NOT NULL);

ALTER TABLE Facturacion 
MODIFY COLUMN id_factura INT AUTO_INCREMENT PRIMARY KEY,
ADD CONSTRAINT FK_Facturacion_Cliente_Fn FOREIGN KEY (cedula_cliente) REFERENCES Cliente(cedula),
ADD CONSTRAINT FK_Facturacion_Empleado_Fn FOREIGN KEY (cedula_empleado) REFERENCES Empleado(cedula),
ADD CONSTRAINT CHK_MontoFinal_Fn CHECK (monto_final > 0),
ADD CONSTRAINT NN_MetodoDePago_Fn CHECK (metodo_de_pago IS NOT NULL),
ADD CONSTRAINT NN_Tipo_Fn CHECK (tipo IS NOT NULL),
ADD CONSTRAINT NN_cedula_cliente_Fn CHECK (cedula_cliente IS NOT NULL),
ADD CONSTRAINT NN_cedula_empleado_Fn CHECK (cedula_empleado IS NOT NULL),
MODIFY COLUMN descuento DOUBLE(10,2) DEFAULT 0.00,
MODIFY COLUMN fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE DetalleReparacion 
ADD CONSTRAINT PK_DetalleReparacion_Dr PRIMARY KEY (id_factura, id_reparacion),
ADD CONSTRAINT FK_DetalleReparacion_Factura_Dr FOREIGN KEY (id_factura) REFERENCES Facturacion(id_factura),
ADD CONSTRAINT FK_DetalleReparacion_Reparacion_Dr FOREIGN KEY (id_reparacion) REFERENCES reparacion(id_reparacion),
ADD CONSTRAINT FK_DetalleReparacion_Empleado_Dr FOREIGN KEY (cedula_empleado) REFERENCES empleado(cedula),
ADD CONSTRAINT CHK_Precio_Dr CHECK (precio > 0),
ADD CONSTRAINT NN_id_factura_Dr CHECK (id_factura IS NOT NULL),
ADD CONSTRAINT NN_id_cedula_empleado_Dr CHECK (cedula_empleado IS NOT NULL);

ALTER TABLE DetalleDevolucion
ADD CONSTRAINT PK_DetalleDevolucion_Dd PRIMARY KEY (id_devolucion, id_producto),
ADD CONSTRAINT FK_DetalleDevolucion_Devolucion_Dd FOREIGN KEY (id_devolucion) REFERENCES Devolucion(id_devolucion),
ADD CONSTRAINT FK_DetalleDevolucion_Producto_Dd FOREIGN KEY (id_producto) REFERENCES Producto(id_producto),
ADD CONSTRAINT FK_DetalleDevolucion_Factura_Dd FOREIGN KEY (id_factura) REFERENCES Facturacion(id_factura),
ADD CONSTRAINT NN_Motivo_Dd CHECK (motivo IS NOT NULL),
ADD CONSTRAINT NN_Estado_Dd CHECK (estado IS NOT NULL),
ADD CONSTRAINT NN_Cantidad_Dd CHECK (cantidad IS NOT NULL),
ADD CONSTRAINT NN_Producto_Dd CHECK (id_producto IS NOT NULL),
ADD CONSTRAINT NN_Factura_Dd CHECK (id_factura IS NOT NULL);

ALTER TABLE DetalleProducto
ADD CONSTRAINT PK_DetalleProducto_Da PRIMARY KEY (id_factura, id_producto),
ADD CONSTRAINT FK_DetalleProducto_Factura_Da FOREIGN KEY (id_factura) REFERENCES Facturacion(id_factura),
ADD CONSTRAINT FK_DetalleProducto_Producto_Da FOREIGN KEY (id_producto) REFERENCES Producto(id_producto),
ADD CONSTRAINT CHK_Precio_Da CHECK (precio_unitario > 0),
ADD CONSTRAINT CHK_Cantidad_Da CHECK (cantidad > 0),
ADD CONSTRAINT NN_id_producto_Da CHECK (id_producto IS NOT NULL),
ADD CONSTRAINT NN_id_factura_Da CHECK (id_factura IS NOT NULL);




