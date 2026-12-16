-- 02_insertar_datos.sql
-- Datos de ejemplo para la base tienda_computadoras
-- Ejecutar UNA sola vez, despues de 01_crear_tablas.sql (Alt+X en DBeaver)

USE tienda_computadoras;

-- 1) Tablas sin dependencias ------------------------------------------

INSERT INTO categorias (nombre) VALUES
('Laptops'),
('Monitores'),
('Perifericos'),
('Componentes'),
('Almacenamiento');

INSERT INTO clientes (nombre, correo, telefono, distrito) VALUES
('Carlos Ramirez',  'carlos.ramirez@gmail.com', '987654321', 'Miraflores'),
('Lucia Fernandez', 'lucia.fernandez@gmail.com', '976543210', 'San Isidro'),
('Jorge Quispe',    'jorge.quispe@hotmail.com',  '965432109', 'Surco'),
('Ana Torres',      'ana.torres@gmail.com',      '954321098', 'La Molina'),
('Miguel Castillo', 'miguel.castillo@outlook.com','943210987', 'San Borja'),
('Valeria Rojas',   'valeria.rojas@gmail.com',   '932109876', 'Jesus Maria'),
('Diego Salazar',   'diego.salazar@gmail.com',   '921098765', 'Lince'),
('Camila Vargas',   'camila.vargas@hotmail.com', '910987654', 'Barranco');

-- 2) Productos (dependen de categorias) ---------------------------------
-- id_categoria: 1 Laptops, 2 Monitores, 3 Perifericos, 4 Componentes, 5 Almacenamiento

INSERT INTO productos (nombre, precio, stock, id_categoria) VALUES
('Laptop Lenovo IdeaPad 3',        2499.00, 12, 1),
('Laptop HP Pavilion 15',          2999.00,  8, 1),
('Laptop ASUS TUF Gaming',         3899.00,  5, 1),
('Monitor LG 24 pulgadas Full HD',  489.00, 20, 2),
('Monitor Samsung 27 pulgadas Curvo',799.00, 10, 2),
('Mouse Logitech M170',              45.00, 60, 3),
('Teclado Redragon Kumara',         129.00, 35, 3),
('Audifonos HyperX Cloud Stinger',  189.00, 18, 3),
('Memoria RAM Kingston 16GB DDR4',  199.00, 40, 4),
('Tarjeta de video RTX 4060',      1699.00,  4, 4),
('SSD Kingston NV2 1TB',            289.00, 25, 5),
('Disco duro Seagate 2TB',          259.00, 15, 5);

-- 3) Ventas (dependen de clientes) ----------------------------------------

INSERT INTO ventas (id_cliente, fecha) VALUES
(1, '2026-09-05'),
(2, '2026-09-18'),
(3, '2026-10-02'),
(4, '2026-10-14'),
(5, '2026-10-27'),
(1, '2026-11-08'),
(6, '2026-11-19'),
(7, '2026-11-25'),
(8, '2026-12-03'),
(2, '2026-12-10');

-- 4) Detalle de ventas (dependen de ventas y productos) ----------------------

INSERT INTO detalle_ventas (id_venta, id_producto, cantidad, precio_unitario) VALUES
(1, 6, 2,   45.00),
(1, 7, 1,  129.00),
(2, 1, 1, 2499.00),
(3, 4, 2,  489.00),
(4, 9, 2,  199.00),
(4, 11, 1, 289.00),
(5, 3, 1, 3899.00),
(6, 8, 1,  189.00),
(6, 6, 1,   45.00),
(7, 2, 1, 2999.00),
(7, 6, 1,   45.00),
(8, 5, 1,  799.00),
(8, 7, 1,  129.00),
(9, 10, 1, 1699.00),
(9, 9, 1,  199.00),
(10, 12, 2, 259.00),
(10, 6, 3,   45.00);

-- 5) Verificacion rapida ------------------------------------------------------

SELECT 'categorias' AS tabla, COUNT(*) AS filas FROM categorias
UNION ALL SELECT 'productos', COUNT(*) FROM productos
UNION ALL SELECT 'clientes', COUNT(*) FROM clientes
UNION ALL SELECT 'ventas', COUNT(*) FROM ventas
UNION ALL SELECT 'detalle_ventas', COUNT(*) FROM detalle_ventas;