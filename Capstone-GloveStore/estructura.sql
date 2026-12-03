-- =====================================================
-- PROYECTO CAPSTONE: GLOVESTORE
-- Base de datos: capstone_project
-- Descripcion: Tienda ficticia de guantes de arquero
-- =====================================================

-- =====================================================
-- 1. CREACION DE TABLAS
-- =====================================================

-- Guardamos los datos de los clientes para poder
-- identificar quienes generan mayores ingresos.

CREATE TABLE IF NOT EXISTS clientes (
    id_cliente SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    ciudad VARCHAR(100)
);

-- Registramos los productos y sus categorias para
-- analizar cuales tienen mayor y menor demanda.

CREATE TABLE IF NOT EXISTS productos (
    id_producto SERIAL PRIMARY KEY,
    nombre_producto VARCHAR(150) NOT NULL,
    categoria VARCHAR(50) NOT NULL,
    precio NUMERIC(10,2) NOT NULL,
    stock INTEGER NOT NULL
);

-- Cada pedido pertenece a un cliente.
-- La fecha se deja inicialmente nullable para poder
-- demostrar el proceso de limpieza de datos.

CREATE TABLE IF NOT EXISTS pedidos (
    id_pedido SERIAL PRIMARY KEY,
    id_cliente INTEGER references clientes(id_cliente) NOT NULL,
    fecha_pedido DATE,
    fecha_registro TIMESTAMP NOT NULL,
    estado VARCHAR(30) NOT NULL
);

-- Esta tabla relaciona los pedidos con los productos.
-- El precio unitario se guarda para conservar el precio
-- historico de venta, aunque luego cambie el catalogo.

CREATE TABLE IF NOT EXISTS detalle_pedidos (
    id_detalle SERIAL PRIMARY KEY,
    id_pedido INTEGER references pedidos(id_pedido)  NOT NULL,
    id_producto INTEGER references productos(id_producto) NOT NULL,
    cantidad INTEGER NOT NULL CHECK (cantidad > 0),
    precio_unitario NUMERIC(10,2)
);

-- =====================================================
-- 2. INSERCION DE CLIENTES
-- =====================================================

INSERT INTO clientes
(nombre, email, ciudad)
VALUES
('Lucas Martinez', 'lucas@gmail.com', 'Buenos Aires'),
('Santiago Fernandez', 'santiago@gmail.com', 'Cordoba'),
('Matias Gonzalez', 'matias@gmail.com', 'Rosario'),
('Nicolas Rodriguez', 'nicolas@gmail.com', 'Buenos Aires'),
('Franco Lopez', 'franco@gmail.com', 'Mendoza');


-- =====================================================
-- 3. INSERCION DE PRODUCTOS
-- =====================================================

INSERT INTO productos
(nombre_producto, categoria, precio, stock)
VALUES
('Pro Grip Elite', 'Profesional', 85000.00, 15),
('Pro Grip Carbon', 'Profesional', 95000.00, 10),
('Starter Basic', 'Principiante', 35000.00, 30),
('Starter Flex', 'Principiante', 42000.00, 25),
('Hybrid Control', 'Intermedio', 62000.00, 20),
('Hybrid Contact', 'Intermedio', 68000.00, 18);


-- =====================================================
-- 4. INSERCION DE PEDIDOS
-- =====================================================

INSERT INTO pedidos
(id_cliente, fecha_pedido, fecha_registro, estado)
VALUES
(1, '2025-01-10', '2025-01-10 10:30:00', 'Entregado'),
(2, '2025-01-15', '2025-01-15 14:20:00', 'Entregado'),
(3, '2025-02-05', '2025-02-05 11:00:00', 'Entregado'),
(4, '2025-02-18', '2025-02-18 16:45:00', 'Entregado'),
(5, '2025-03-03', '2025-03-03 09:15:00', 'Entregado'),
(1, '2025-03-12', '2025-03-12 13:30:00', 'Entregado'),
(2, NULL, '2025-03-20 17:00:00', 'Entregado'),
(3, '2025-04-08', '2025-04-08 12:10:00', 'Entregado'),
(4, '2025-04-15', '2025-04-15 15:25:00', 'Cancelado'),
(1, '2025-04-22', '2025-04-22 18:40:00', 'Entregado');


-- =====================================================
-- 5. INSERCION DEL DETALLE DE PEDIDOS
-- =====================================================

INSERT INTO detalle_pedidos
(id_pedido, id_producto, cantidad, precio_unitario)
VALUES
(3, 1, 2, 85000.00),
(3, 3, 1, 35000.00),

(4, 2, 1, 95000.00),
(4, 5, 2, 62000.00),

(5, 3, 3, 35000.00),
(5, 4, 1, 42000.00),

(6, 1, 1, 85000.00),
(6, 6, 2, 68000.00),

(7, 5, 2, 62000.00),
(7, 3, 1, 35000.00),

(8, 4, 2, 42000.00),
(8, 6, 1, 68000.00),

(9, 2, 1, NULL),
(9, 3, 2, 35000.00),

(10, 1, 1, 85000.00),
(10, 5, 1, 62000.00),

(11, 2, 2, 95000.00),

(12, 4, 1, 42000.00),
(12, 6, 2, 68000.00);

-- =====================================================
-- 6. IDENTIFICACION DE VALORES NULOS
-- =====================================================

-- Revisamos si existen fechas faltantes antes del analisis.
SELECT *
FROM pedidos
WHERE fecha_pedido IS NULL;

-- Revisamos si existen precios unitarios faltantes.
SELECT *
FROM detalle_pedidos
WHERE precio_unitario IS NULL;


-- =====================================================
-- 7. LIMPIEZA DE DATOS
-- =====================================================

-- Recuperamos las fechas faltantes utilizando la fecha
-- de registro del pedido como fuente alternativa.

UPDATE pedidos
SET fecha_pedido = COALESCE(fecha_pedido, fecha_registro::DATE)
WHERE fecha_pedido IS NULL;

-- Recuperamos los precios faltantes utilizando el precio
-- actual del producto como referencia de respaldo.
-- En este dataset ficticio, el precio del catalogo esta
-- disponible para todos los productos.

UPDATE detalle_pedidos AS dp
SET precio_unitario = COALESCE(dp.precio_unitario, p.precio)
FROM productos AS p
WHERE dp.id_producto = p.id_producto
AND dp.precio_unitario IS NULL;


-- =====================================================
-- 8. VERIFICACION FINAL DE LA LIMPIEZA
-- =====================================================

-- Comprobamos que no queden fechas sin completar.

SELECT COUNT(*) AS fechas_nulas
FROM pedidos
WHERE fecha_pedido IS NULL;

-- Comprobamos que no queden precios sin completar.

SELECT COUNT(*) AS precios_nulos
FROM detalle_pedidos
WHERE precio_unitario IS NULL;

