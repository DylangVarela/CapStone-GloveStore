-- =====================================================
-- CONSULTA 1: TOP 5 CLIENTES POR GASTO TOTAL
-- =====================================================

-- Identificamos a los clientes que generan mayores
-- ingresos para reconocer a los compradores mas valiosos.
-- Excluimos los pedidos cancelados porque no representan
-- ventas concretadas para el negocio.

SELECT
    c.id_cliente,
    c.nombre,
    c.ciudad,
    COUNT(DISTINCT pe.id_pedido) AS cantidad_pedidos,
    SUM(dp.cantidad * dp.precio_unitario) AS gasto_total

FROM clientes AS c

INNER JOIN pedidos AS pe
    ON c.id_cliente = pe.id_cliente

INNER JOIN detalle_pedidos AS dp
    ON pe.id_pedido = dp.id_pedido

WHERE pe.estado <> 'Cancelado'

GROUP BY
    c.id_cliente,
    c.nombre,
    c.ciudad

ORDER BY gasto_total DESC

LIMIT 5;


-- =====================================================
-- CONSULTA 2: VENTAS TOTALES POR MES
-- =====================================================

-- Analizamos la evolucion mensual de los ingresos
-- para identificar periodos de mayor y menor actividad.
-- Esta informacion permite planificar promociones,
-- stock y campañas comerciales.

SELECT
    DATE_TRUNC('month', pe.fecha_pedido)::DATE AS mes,
    SUM(dp.cantidad * dp.precio_unitario) AS ventas_totales,
    SUM(dp.cantidad) AS unidades_vendidas,
    COUNT(DISTINCT pe.id_pedido) AS total_pedidos

FROM pedidos AS pe

INNER JOIN detalle_pedidos AS dp
    ON pe.id_pedido = dp.id_pedido

WHERE pe.estado <> 'Cancelado'

GROUP BY DATE_TRUNC('month', pe.fecha_pedido)

ORDER BY mes;


-- =====================================================
-- CONSULTA 3: LOS 3 PRODUCTOS MENOS VENDIDOS
-- =====================================================

-- Detectamos los productos con menor cantidad de
-- unidades vendidas para identificar posibles problemas
-- de demanda y evaluar futuras promociones.
-- Utilizamos LEFT JOIN para incluir tambien los productos
-- que todavia no registraron ninguna venta.

SELECT
    p.id_producto,
    p.nombre_producto,
    p.categoria,
    COALESCE(SUM(dp.cantidad), 0) AS unidades_vendidas

FROM productos AS p

LEFT JOIN detalle_pedidos AS dp
    ON p.id_producto = dp.id_producto

LEFT JOIN pedidos AS pe
    ON dp.id_pedido = pe.id_pedido
    AND pe.estado <> 'Cancelado'

GROUP BY
    p.id_producto,
    p.nombre_producto,
    p.categoria

ORDER BY
    unidades_vendidas ASC,
    p.nombre_producto ASC

LIMIT 3;


-- =====================================================
-- CONSULTA 4: RANKING DE PRODUCTOS POR CATEGORIA
-- =====================================================

-- Comparamos los ingresos generados por cada producto
-- dentro de su categoria para conocer cuales tienen
-- mejor rendimiento comercial.
-- Utilizamos RANK() para establecer posiciones sin
-- perder los empates entre productos.

WITH ventas_por_producto AS (

    SELECT
        p.id_producto,
        p.nombre_producto,
        p.categoria,
        SUM(dp.cantidad * dp.precio_unitario) AS ingresos,
        SUM(dp.cantidad) AS unidades_vendidas

    FROM productos AS p

    INNER JOIN detalle_pedidos AS dp
        ON p.id_producto = dp.id_producto

    INNER JOIN pedidos AS pe
        ON dp.id_pedido = pe.id_pedido

    WHERE pe.estado <> 'Cancelado'

    GROUP BY
        p.id_producto,
        p.nombre_producto,
        p.categoria
)

SELECT
    id_producto,
    nombre_producto,
    categoria,
    unidades_vendidas,
    ingresos,

    RANK() OVER (
        PARTITION BY categoria
        ORDER BY ingresos DESC
    ) AS ranking_categoria

FROM ventas_por_producto

ORDER BY
    categoria,
    ranking_categoria;


-- =====================================================
-- CONSULTA 5: ANALISIS DE VENTAS POR CATEGORIA
-- =====================================================

-- Identificamos que categoria genera mayores ingresos
-- para orientar las decisiones de compra de stock
-- y las estrategias de comercializacion.

SELECT
    p.categoria,
    SUM(dp.cantidad) AS unidades_vendidas,
    SUM(dp.cantidad * dp.precio_unitario) AS ingresos_totales,
    ROUND(
        AVG(dp.precio_unitario),
        2
    ) AS precio_promedio

FROM productos AS p

INNER JOIN detalle_pedidos AS dp
    ON p.id_producto = dp.id_producto

INNER JOIN pedidos AS pe
    ON dp.id_pedido = pe.id_pedido

WHERE pe.estado <> 'Cancelado'

GROUP BY p.categoria

ORDER BY ingresos_totales DESC;