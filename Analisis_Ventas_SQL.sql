-- ANÁLISIS DE PROYECTO CON SQL

-- ¿Cuantas transacciones tiene el dataset?
SELECT COUNT(*) AS total_ventas
FROM ventas;

-- ¿Cuál es el monto total de ventas netas, considerando también el efecto de devoluciones?
SELECT ROUND(SUM(Venta_Neta),0) AS ventas_netas_totales
FROM ventas;

-- ¿Cuántas unidades se vendieron en total?
SELECT SUM(Cantidad) AS unidades_vendidas
FROM ventas;

-- ¿Cuál es el precio unitario promedio de los productos?
SELECT ROUND(AVG(Precio_Unitario),0) AS precio_unitario_promedio
FROM ventas;

-- ¿Cuál es el descuento promedio?
SELECT AVG(Descuento) * 100 AS descuento_promedio
FROM ventas;

-- Análisis de ventas por mes
SELECT
    Mes,
    ROUND(SUM(Venta_Neta),0) AS ventas_netas
FROM ventas
GROUP BY Mes;

-- Análisis de ventas por categoría
SELECT
    Categoria,
    SUM(Venta_Neta) AS ventas_netas
FROM ventas_nueva
GROUP BY Categoria
ORDER BY ventas_netas DESC;

-- Análisis de ventas por region
SELECT
    Region,
    SUM(Venta_Neta) AS ventas_netas
FROM ventas
GROUP BY Region
ORDER BY ventas_netas DESC;

-- Análisis de descuentos
SELECT
    Categoria,
    AVG(Descuento) AS descuento_promedio
FROM ventas
GROUP BY Categoria
ORDER BY descuento_promedio DESC;

-- Análisis de devoluciones

SELECT
    Estado_Venta,
    COUNT(*) AS cantidad_ventas,
    SUM(Venta_Neta) AS ventas_netas
FROM ventas
GROUP BY Estado_Venta
ORDER BY cantidad_ventas DESC;

-- Análisis de ventas por mes

