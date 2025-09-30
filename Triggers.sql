use g04;

-- Verifica si hay productos en Stock a la hora de realizar una venta y si no hay, no se ejecuta la venta
DELIMITER $$
CREATE TRIGGER verificarInvenVenta
BEFORE INSERT ON DetalleProducto
FOR EACH ROW
BEGIN
    DECLARE disponible INT;
    SET disponible = (SELECT stock FROM Producto WHERE id_producto = NEW.id_producto);
    IF disponible < NEW.cantidad THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Inventario insuficiente para realizar la venta.';
    END IF;
END$$
DELIMITER ;

-- Mantener una tabla de estadística de ventas actualizada cada vez que se inserta un detalle de factura
DELIMITER $$
CREATE TRIGGER trg_actualizar_estadisticas_ventas
AFTER INSERT ON DetalleProducto
FOR EACH ROW
BEGIN
    INSERT INTO EstadisticasVentas (id_producto, cantidad_vendida, monto_total)
    VALUES (NEW.id_producto, NEW.cantidad, NEW.precio_unitario * NEW.cantidad)
    ON DUPLICATE KEY UPDATE
        cantidad_vendida = cantidad_vendida + NEW.cantidad,
        monto_total = monto_total + (NEW.precio_unitario * NEW.cantidad);
END$$
DELIMITER ;

-- Validar que el descuento este bien asignado de acuerdo al monto
DELIMITER $$
CREATE TRIGGER trg_validar_descuento_factura_insert
BEFORE INSERT ON Facturacion
FOR EACH ROW
BEGIN
    -- Validar descuento según el rango del monto total
    IF NEW.monto_final >= 100 AND NEW.monto_final < 200 THEN
        IF NEW.descuento != 0.05 THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'El descuento debe ser del 5% para montos entre $100 y $200.';
        END IF;
    ELSEIF NEW.monto_final >= 200 AND NEW.monto_final < 300 THEN
        IF NEW.descuento != 0.07 THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'El descuento debe ser del 7% para montos entre $200 y $300.';
        END IF;
    ELSEIF NEW.monto_final >= 300 THEN
        IF NEW.descuento != 0.09 THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'El descuento debe ser del 9% para montos de $300 en adelante.';
        END IF;
    ELSE
        IF NEW.descuento != 0 THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'El descuento debe ser 0% para montos menores a $100.';
        END IF;
    END IF;
END$$
DELIMITER ;

-- Validar que el descuento este bien asignado a la hora de actualizar los detalles de la factura
DELIMITER $$
CREATE TRIGGER trg_validar_descuento_factura_update
BEFORE UPDATE ON Facturacion
FOR EACH ROW
BEGIN
    -- Validar descuento según el rango del monto total
    IF NEW.monto_final >= 100 AND NEW.monto_final < 200 THEN
        IF NEW.descuento != 0.05 THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'El descuento debe ser del 5% para montos entre $100 y $200.';
        END IF;
    ELSEIF NEW.monto_final >= 200 AND NEW.monto_final < 300 THEN
        IF NEW.descuento != 0.07 THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'El descuento debe ser del 7% para montos entre $200 y $300.';
        END IF;
    ELSEIF NEW.monto_final >= 300 THEN
        IF NEW.descuento != 0.09 THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'El descuento debe ser del 9% para montos de $300 en adelante.';
        END IF;
    ELSE
        IF NEW.descuento != 0 THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'El descuento debe ser 0% para montos menores a $100.';
        END IF;
    END IF;
END$$
DELIMITER ;

