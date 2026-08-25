-- ══════════════════════════════════════════
-- MiniStore — Soluciones con Outer JOINs
-- Autor: Maria Victoria Gonzalez
-- Fecha: 25/08/2026
-- ══════════════════════════════════════════

-- ── CONSULTA 1: LEFT JOIN ─────────────────
-- Pregunta de negocio: ¿Qué productos del catálogo nunca fueron vendidos?
-- Mostrá todos los productos y sus ventas asociadas.
-- Filtrado con IS NULL para aislar exactamente los productos sin ventas.

SELECT 
    p.producto_id,
    p.nombre AS nombre_producto,
    p.categoria,
    v.venta_id,
    v.fecha_venta
FROM productos p
LEFT JOIN ventas v ON p.producto_id = v.producto_id
WHERE v.venta_id IS NULL;


-- ── CONSULTA 2: RIGHT JOIN ────────────────
-- Pregunta de negocio: ¿Existen ventas registradas con productos
-- que no figuran en nuestro catálogo? (posible error de carga de datos)
-- Filtrado con IS NULL para aislar las ventas huérfanas sin datos de catálogo.

SELECT 
    v.venta_id,
    v.producto_id AS producto_id_venta,
    v.cantidad,
    v.fecha_venta,
    p.nombre AS nombre_producto
FROM productos p
RIGHT JOIN ventas v ON p.producto_id = v.producto_id
WHERE p.producto_id IS NULL;


-- ── CONSULTA 3: FULL OUTER JOIN ───────────
-- Pregunta de negocio: Vista completa de auditoría que muestre
-- todos los productos y todas las ventas sin perder ninguna fila,
-- identificando tanto productos sin ventas como ventas sin producto.

SELECT 
    p.producto_id AS producto_id_catalogo,
    p.nombre AS nombre_producto,
    v.venta_id,
    v.producto_id AS producto_id_venta,
    v.cantidad,
    v.fecha_venta
FROM productos p
FULL OUTER JOIN ventas v ON p.producto_id = v.producto_id;
