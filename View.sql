use g04;

-- La vista Facturas_Detalladas combina los detalles de productos vendidos y reparaciones realizadas asociados a las facturas.
CREATE VIEW Facturas_Detalladas AS
SELECT f.id_factura, f.cedula_cliente, f.cedula_empleado, f.tipo, dp.id_producto AS 'Id_Artículo - Id_Reparación', dp.precio_unitario AS 'Precio Unitario', dp.cantidad AS Cantidad, dp.precio_unitario*dp.cantidad AS 'Precio final (Precio_Unitario * Cantidad)'
FROM Facturacion AS f INNER JOIN DetalleProducto AS dp USING (id_factura)
UNION
SELECT f.id_factura, f.cedula_cliente, f.cedula_empleado, f.tipo, dr.id_reparacion AS 'Id_Artículo - Id_Reparación', dr.precio AS 'Precio Unitario', 1 AS Cantidad, dr.precio AS 'Precio final (Precio_Unitario * Cantidad)'
FROM Facturacion AS f INNER JOIN DetalleReparacion AS dr USING (id_factura);

-- La vista ProductosMasVendidos muestra un reporte de los productos más vendidos.
CREATE VIEW ProductosMasVendidos AS
SELECT p.id_producto, p.nombre AS producto, SUM(df.cantidad) AS cantidad_total, SUM(df.cantidad * df.precio_unitario) AS monto_total
FROM DetalleProducto df JOIN Producto p ON df.id_producto = p.id_producto
GROUP BY p.id_producto, p.nombre
ORDER BY cantidad_total DESC, SUM(df.cantidad * df.precio_unitario)DESC;
