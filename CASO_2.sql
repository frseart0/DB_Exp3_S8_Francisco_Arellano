ALTER TABLE EMPLEADO
ADD CONSTRAINT ck_empleado_sueldo_minimo
CHECK (sueldo_base >= 400000);

ALTER TABLE VENDEDOR
ADD CONSTRAINT ck_vendedor_comision
CHECK (comision_venta BETWEEN 0 AND 0.25);

ALTER TABLE PRODUCTO
ADD CONSTRAINT ck_producto_stock_minimo
CHECK (stock_minimo >= 3);

ALTER TABLE PROVEEDOR
ADD CONSTRAINT unq_proveedor_email
UNIQUE (email);

ALTER TABLE MARCA
ADD CONSTRAINT unq_marca_nombre
UNIQUE (nombre_marca);

ALTER TABLE DETALLE_VENTA
ADD CONSTRAINT ck_detalleventa_cantidad
CHECK (cantidad > 0);
