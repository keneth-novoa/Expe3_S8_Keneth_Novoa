-- ======================================
-- SECUENCIAS PARA ID_AUTOINCREMENTALES - Parte 2
-- ======================================

-- Secuencia para SALUD (parte en 2050 e incrementa de 10)
CREATE SEQUENCE seq_salud
    START WITH 2050
    INCREMENT BY 10
    NOCACHE;

-- Secuencia para EMPLEADO (parte en 750 e incrementa de 3)
CREATE SEQUENCE seq_empleado
    START WITH 750
    INCREMENT BY 3
    NOCACHE;


-- ======================
-- POBLAMIENTO DE TABLAS
-- ======================

-- Tabla REGION
INSERT INTO region (nom_region) VALUES ('Region Metropolitana');
INSERT INTO region (nom_region) VALUES ('Valparaiso');
INSERT INTO region (nom_region) VALUES ('Biobio');
INSERT INTO region (nom_region) VALUES ('Los Lagos');

-- Tabla MEDIO_PAGO
INSERT INTO medio_pago (nombre_mpago) VALUES ('Efectivo');
INSERT INTO medio_pago (nombre_mpago) VALUES ('Tarjeta Debito');
INSERT INTO medio_pago (nombre_mpago) VALUES ('Tarjeta Credito');
INSERT INTO medio_pago (nombre_mpago) VALUES ('Cheque');

-- Tabla AFP
INSERT INTO afp (nom_afp) VALUES ('Habitat');
INSERT INTO afp (nom_afp) VALUES ('Cuprum');
INSERT INTO afp (nom_afp) VALUES ('Provida');
INSERT INTO afp (nom_afp) VALUES ('Planvital');

-- Tabla SALUD usando la secuencia
INSERT INTO salud (id_salud, nom_salud) VALUES (seq_salud.NEXTVAL, 'Fonasa');
INSERT INTO salud (id_salud, nom_salud) VALUES (seq_salud.NEXTVAL, 'Isapre Colmena');
INSERT INTO salud (id_salud, nom_salud) VALUES (seq_salud.NEXTVAL, 'Isapre Banmedica');
INSERT INTO salud (id_salud, nom_salud) VALUES (seq_salud.NEXTVAL, 'Isapre Cruz Blanca');

-- Tabla EMPLEADO usando secuencia
INSERT INTO empleado (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno,
                      fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado,
                      cod_empleado, cod_salud, cod_afp)
VALUES (seq_empleado.NEXTVAL, '11111111-1', 'Marcela', 'González', 'Pérez', DATE '2021-11-15', 950000, 80000, 'S', 'Vendedor', NULL, 2050, 210);

INSERT INTO empleado (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno,
                      fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado,
                      cod_empleado, cod_salud, cod_afp)
VALUES (seq_empleado.NEXTVAL, '22222222-2', 'José', 'Muñoz', 'Ramírez', DATE '2022-06-15', 900000, 75000, 'S', 'Vendedor', NULL, 2060, 216);

INSERT INTO empleado (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno,
                      fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado,
                      cod_empleado, cod_salud, cod_afp)
VALUES (seq_empleado.NEXTVAL, '33333333-3', 'Verónica', 'Soto', 'Alarcón', DATE '2023-01-10', 880000, 70000, 'S', 'Vendedor', NULL, 2070, 222);

INSERT INTO empleado (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno,
                      fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado,
                      cod_empleado, cod_salud, cod_afp)
VALUES (seq_empleado.NEXTVAL, '44444444-4', 'Luis', 'Reyes', 'Fuentes', DATE '2023-08-01', 560000, NULL, 'S', 'Vendedor', NULL, 2080, 228);

INSERT INTO empleado (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno,
                      fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado,
                      cod_empleado, cod_salud, cod_afp)
VALUES (seq_empleado.NEXTVAL, '55555555-5', 'Fernanda', 'Salas', 'Herrera', DATE '2023-05-15', 570000, NULL, 'S', 'Administrativo', NULL, 2050, 210);

INSERT INTO empleado (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno,
                      fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado,
                      cod_empleado, cod_salud, cod_afp)
VALUES (seq_empleado.NEXTVAL, '66666666-6', 'Claudia', 'Fernández', 'Lagos', DATE '2023-02-01', 600000, NULL, 'S', 'Vendedor', NULL, 2060, 216);

INSERT INTO empleado (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno,
                      fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado,
                      cod_empleado, cod_salud, cod_afp)
VALUES (seq_empleado.NEXTVAL, '77777777-7', 'Carlos', 'Navarro', 'Vega', DATE '2023-08-15', 610000, NULL, 'S', 'Vendedor', NULL, 2070, 222);

INSERT INTO empleado (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno,
                      fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado,
                      cod_empleado, cod_salud, cod_afp)
VALUES (seq_empleado.NEXTVAL, '88888888-8', 'Diego', 'Mella', 'Contreras', DATE '2023-08-15', 620000, NULL, 'S', 'Administrativo', NULL, 2080, 228);

INSERT INTO empleado (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno,
                      fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado,
                      cod_empleado, cod_salud, cod_afp)
VALUES (seq_empleado.NEXTVAL, '99999999-9', 'Javiera', 'Pino', 'Rojas', DATE '2023-05-18', 650000, NULL, 'S', 'Administrativo', NULL, 2050, 210);

INSERT INTO empleado (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno,
                      fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado,
                      cod_empleado, cod_salud, cod_afp)
VALUES (seq_empleado.NEXTVAL, '10101010-0', 'Tomás', 'Vidal', 'Espinoza', DATE '2023-06-12', 532000, NULL, 'S', 'Vendedor', NULL, 2060, 216);

-- Tabla VENTA (identity empieza en 5050)
INSERT INTO venta (fecha_venta, total_venta, cod_mpago, cod_empleado) VALUES (DATE '2023-05-15', 225599, 12, 771);
INSERT INTO venta (fecha_venta, total_venta, cod_mpago, cod_empleado) VALUES (DATE '2023-05-23', 254999, 13, 777);
INSERT INTO venta (fecha_venta, total_venta, cod_mpago, cod_empleado) VALUES (DATE '2023-05-17', 460999, 11, 759);

-- Tabla VENDEDOR (comisiones)
INSERT INTO vendedor (id_empleado, comision_venta) VALUES (759, 0.10);
INSERT INTO vendedor (id_empleado, comision_venta) VALUES (753, 0.15);
INSERT INTO vendedor (id_empleado, comision_venta) VALUES (756, 0.20);
