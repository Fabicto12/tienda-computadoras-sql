-- 03_consultas.sql
-- Consultas de analisis para tienda_computadoras
-- Ejecuta cada consulta por separado: clic dentro de ella y Ctrl+Enter

USE tienda_computadoras;

-- ============================================================
-- 1) VENTAS POR MES
-- JOIN: une ventas con su detalle para poder calcular el importe.
-- SUM: suma cantidad * precio de cada linea.
-- GROUP BY: agrupa los resultados por mes.
-- ============================================================
SELECT
    DATE_FORMAT(v.fecha, '%Y-%m')           AS mes,
    COUNT(DISTINCT v.id_venta)              AS num_ventas,
    SUM(d.cantidad * d.precio_unitario)     AS total_vendido
FROM ventas v
JOIN detalle_ventas d ON d.id_venta = v.id_venta
GROUP BY DATE_FORMAT(v.fecha, '%Y-%m')
ORDER BY mes;

-- ============================================================
-- 2) PRODUCTOS MAS VENDIDOS (top 5 por unidades)
-- ============================================================
SELECT
    p.nombre                                AS producto,
    SUM(d.cantidad)                         AS unidades_vendidas,
    SUM(d.cantidad * d.precio_unitario)     AS ingresos
FROM detalle_ventas d
JOIN productos p ON p.id_producto = d.id_producto
GROUP BY p.id_producto, p.nombre
ORDER BY unidades_vendidas DESC, ingresos DESC
LIMIT 5;

-- ============================================================
-- 3) PRODUCTOS CON STOCK BAJO (10 unidades o menos)
-- ============================================================
SELECT
    p.nombre                                AS producto,
    c.nombre                                AS categoria,
    p.stock
FROM productos p
JOIN categorias c ON c.id_categoria = p.id_categoria
WHERE p.stock <= 10
ORDER BY p.stock ASC;

-- ============================================================
-- 4) VENTAS POR CATEGORIA (util para el dashboard de Power BI)
-- ============================================================
SELECT
    c.nombre                                AS categoria,
    SUM(d.cantidad)                         AS unidades,
    SUM(d.cantidad * d.precio_unitario)     AS ingresos
FROM detalle_ventas d
JOIN productos p  ON p.id_producto  = d.id_producto
JOIN categorias c ON c.id_categoria = p.id_categoria
GROUP BY c.id_categoria, c.nombre
ORDER BY ingresos DESC;

-- ============================================================
-- 5) MEJORES CLIENTES (cuanto ha gastado cada uno)
-- ============================================================
SELECT
    cl.nombre                               AS cliente,
    cl.distrito,
    COUNT(DISTINCT v.id_venta)              AS compras,
    SUM(d.cantidad * d.precio_unitario)     AS total_gastado
FROM clientes cl
JOIN ventas v          ON v.id_cliente = cl.id_cliente
JOIN detalle_ventas d  ON d.id_venta   = v.id_venta
GROUP BY cl.id_cliente, cl.nombre, cl.distrito
ORDER BY total_gastado DESC;
