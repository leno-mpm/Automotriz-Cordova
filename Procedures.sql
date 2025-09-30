use g04;
-- Registra una venta insertando los datos en la tabla DetalleFactura y actualiza el stock del producto restando la cantidad vendida.
delimiter $$
CREATE PROCEDURE registrarVenta(IN id_factura INT, IN producto INT, IN precio double(10,2), IN cantidadRestar INT)
BEGIN
	INSERT INTO DetalleFactura VALUE (id_factura, producto, precio, cantidadRestar);
    update producto set cantidad = cantidad - cantidadRestar where id_producto = producto;
end$$
delimiter ;

-- Genera un reporte de ventas basado en un rango de fechas y un cliente específico.
delimiter $$
CREATE PROCEDURE reporteVentas(IN p_fecha_inicio DATE, IN p_fecha_fin TIMESTAMP, IN p_cedula_cliente CHAR(10))
begin
SELECT f.id_factura, f.fecha, c.nombre AS cliente, df.id_producto, df.cantidad, df.precio
    FROM Facturacion f JOIN Cliente c ON f.cedula_cliente = c.cedula
	JOIN DetalleProducto df ON f.id_factura = df.id_factura
    WHERE f.fecha BETWEEN p_fecha_inicio AND p_fecha_fin
	AND f.cedula_cliente = p_cedula_cliente;
end$$
delimiter ;

-- Genera un reporte de los productos más vendidos dentro de un rango de fechas.
delimiter $$
CREATE PROCEDURE sp_reporte_productos_mas_vendidos (
    IN p_fecha_inicio DATE,
    IN p_fecha_fin DATE
)
begin
    SELECT p.nombre AS producto, SUM(df.cantidad) AS cantidad_vendida, SUM(df.precio * df.cantidad) AS monto_total
    FROM DetalleFactura df JOIN Producto p ON df.id_producto = p.id_producto
    JOIN Facturacion f ON df.id_factura = f.id_factura
    WHERE f.fecha BETWEEN p_fecha_inicio AND p_fecha_fin
    GROUP BY p.id_producto
    ORDER BY cantidad_vendida DESC, monto_total DESC;
end$$
delimiter ;

