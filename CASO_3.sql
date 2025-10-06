ALTER TABLE AFP MODIFY id_afp GENERATED ALWAYS AS IDENTITY (START WITH 210);

INSERT INTO AFP (nom_afp)
VALUES ('AFP Habitat');
INSERT INTO AFP (nom_afp)
VALUES ('AFP Cuprum');
INSERT INTO AFP (nom_afp)
VALUES ('AFP Provida');
INSERT INTO AFP (nom_afp)
VALUES ('AFP PlanVital');

INSERT INTO SALUD (id_salud,nom_salud)
VALUES (2050,'Fonasa');
INSERT INTO SALUD (id_salud,nom_salud)
VALUES (2060,'Isapre Colmena');
INSERT INTO SALUD (id_salud,nom_salud)
VALUES (2070,'Isapre Banmédica');
INSERT INTO SALUD (id_salud,nom_salud)
VALUES (2080,'Isapre Cruz Blanca');

INSERT INTO MEDIO_PAGO (id_mpago,nombre_mpago)
VALUES (11,'Efectivo');
INSERT INTO MEDIO_PAGO (id_mpago,nombre_mpago)
VALUES (12,'Tarjeta Débito');
INSERT INTO MEDIO_PAGO (id_mpago,nombre_mpago)
VALUES (13,'Tarjeta Crédito');
INSERT INTO MEDIO_PAGO (id_mpago,nombre_mpago)
VALUES (14,'Cheque');

INSERT INTO EMPLEADO (
    id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno,
    fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado,
    cod_empleado, cod_salud, cod_afp
) VALUES (750, '11111111-1', 'Marcela', 'González', 'Pérez',
          TO_DATE('15/03/22','DD/MM/YY'), 950000, 80000, 'S', 'Administrativo',
          NULL, 2050, 210);

INSERT INTO EMPLEADO VALUES (753, '22222222-2', 'José', 'Muñoz', 'Ramírez',
          TO_DATE('10/07/21','DD/MM/YY'), 900000, 75000, 'S', 'Administrativo',
          NULL, 2060, 216);

INSERT INTO EMPLEADO VALUES (756, '33333333-3', 'Verónica', 'Soto', 'Alarcón',
          TO_DATE('05/01/20','DD/MM/YY'), 880000, 70000, 'S', 'Vendedor',
          750, 2060, 228);

INSERT INTO EMPLEADO VALUES (759, '44444444-4', 'Luis', 'Reyes', 'Fuentes',
          TO_DATE('01/04/23','DD/MM/YY'), 560000, NULL, 'S', 'Vendedor',
          750, 2070, 228);

INSERT INTO EMPLEADO VALUES (762, '55555555-5', 'Claudia', 'Fernández', 'Lagos',
          TO_DATE('15/04/23','DD/MM/YY'), 600000, NULL, 'S', 'Vendedor',
          753, 2070, 216);

INSERT INTO EMPLEADO VALUES (765, '66666666-6', 'Carlos', 'Navarro', 'Vega',
          TO_DATE('01/05/23','DD/MM/YY'), 610000, NULL, 'S', 'Administrativo',
          753, 2060, 210);

INSERT INTO EMPLEADO VALUES (768, '77777777-7', 'Javiera', 'Pino', 'Rojas',
          TO_DATE('10/05/23','DD/MM/YY'), 650000, NULL, 'S', 'Administrativo',
          750, 2050, 210);

INSERT INTO EMPLEADO VALUES (771, '88888888-8', 'Diego', 'Mella', 'Contreras',
          TO_DATE('12/05/23','DD/MM/YY'), 620000, NULL, 'S', 'Vendedor',
          750, 2060, 216);

INSERT INTO EMPLEADO VALUES (774, '99999999-9', 'Fernanda', 'Salas', 'Herrera',
          TO_DATE('18/05/23','DD/MM/YY'), 570000, NULL, 'S', 'Vendedor',
          753, 2070, 228);

INSERT INTO EMPLEADO VALUES (777, '10101010-0', 'Tomás', 'Vidal', 'Espinoza',
          TO_DATE('01/06/23','DD/MM/YY'), 530000, NULL, 'S', 'Vendedor',
          NULL, 2050, 222);
          
INSERT INTO VENTA (fecha_venta,total_venta,cod_mpago,cod_empleado)
VALUES(TO_DATE('12/05/23','DD/MM/YY'),225990,12,771);
INSERT INTO VENTA (fecha_venta,total_venta,cod_mpago,cod_empleado)
VALUES(TO_DATE('12/05/23','DD/MM/YY'),524990,13,777);
INSERT INTO VENTA (fecha_venta,total_venta,cod_mpago,cod_empleado)
VALUES(TO_DATE('12/05/23','DD/MM/YY'),466990,11,759);

