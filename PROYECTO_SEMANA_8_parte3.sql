
-- ======================
-- INFORMES -- Parte 3
-- ======================

-- Informe 1: empleados activos con bono de jefatura
SELECT 
    e.id_empleado AS IDENTIFICADOR,
    e.nombre_empleado || ' ' || e.apellido_paterno || ' ' || e.apellido_materno AS "NOMBRE COMPLETO",
    e.sueldo_base AS SALARIO,
    e.bono_jefatura AS BONIFICACION,
    (e.sueldo_base + e.bono_jefatura) AS "SALARIO SIMULADO"
FROM empleado e
WHERE e.activo = 'S'
  AND e.bono_jefatura IS NOT NULL
ORDER BY "SALARIO SIMULADO" DESC, e.apellido_paterno DESC;


-- Informe 2: empleados con sueldo entre 550.000 y 800.000 + aumento 8%
SELECT 
    e.nombre_empleado || ' ' || e.apellido_paterno || ' ' || e.apellido_materno AS EMPLEADO,
    e.sueldo_base AS SUELDO,
    (e.sueldo_base * 0.08) AS "POSIBLE AUMENTO",
    (e.sueldo_base * 1.08) AS "SUELDO SIMULADO"
FROM empleado e
WHERE e.sueldo_base BETWEEN 550000 AND 800000
ORDER BY e.sueldo_base ASC;
