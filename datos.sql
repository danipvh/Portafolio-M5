-- POBLAR DATOS --

-- Insertar usuarios
INSERT INTO usuario (nombre, email) VALUES
('Alice', 'alice@example.com'),
('Bob', 'bob@example.com'),
('Charlie', 'charlie@example.com'),
('Diana', 'diana@example.com');
SELECT * FROM usuario;


-- Insertar productos
INSERT INTO producto (nombre, precio) VALUES
('Notebook', 460000),
('Smartphone', 145000),
('Tablet', 78000),
('Headphones', 37000);
SELECT * FROM producto;


-- Insertar inventario
INSERT INTO inventario (id_producto, stock) VALUES
(1, 50),
(2, 100),
(3, 75),
(4, 200);
SELECT * FROM inventario;


-- Insertar órdenes de compra
INSERT INTO orden_compra (id_usuario, fecha, total) VALUES    
(1, '05-02-2026', 505000),
(2, '03-02-2026', 145000),
(3, '03-01-2026', 78000),
(4, '04-01-2026', 37000);
SELECT * FROM orden_compra;


-- Insertar items en la orden de compra
INSERT INTO orden_item (id_orden, id_producto, cantidad, precio_unitario) VALUES
(1, 1, 1, 460000),
(1, 4, 1, 37000),
(2, 2, 1, 145000),
(3, 3, 1, 78000),
(4, 4, 1, 37000);
SELECT * FROM orden_item;


-- CONSULTAS DE PRUEBA --

-- Oferta de verano
UPDATE producto
SET precio = ROUND(precio * 0.80, 2);


-- Stock critico menos de 5 unidades
SELECT p.id_producto, p.nombre, i.stock
FROM inventario i
JOIN producto p USING (id_producto)
WHERE i.stock <= 5;


-- SIMULA COMPRA CON IVA --
-- Crear la orden para el usuario 1
INSERT INTO orden_compra (id_usuario, fecha, total)
VALUES (1, '2022-12-15', 0)
RETURNING id_orden;

-- Insertar ítems de la orden usando el id_orden capturado
INSERT INTO orden_item (id_orden, id_producto, cantidad, precio_unitario) VALUES
(5, 1, 2, 920000),
(5, 3, 1, 78000),
(5, 4, 1, 37000);

-- Calcular el total de la orden con IVA incluido
UPDATE orden_compra
SET total = (
  SELECT SUM(cantidad * precio_unitario * 1.19) AS total_con_iva
  FROM orden_item
  WHERE id_orden = 5
)
WHERE id_orden = 5;

-- Mostrar subtotal y total con IVA
SELECT 
    SUM(oi.cantidad * oi.precio_unitario) AS subtotal,
    ROUND(SUM(oi.cantidad * oi.precio_unitario) * 1.19, 2) AS total_con_iva
FROM orden_item oi
WHERE oi.id_orden = 5;

-- Total de ventas en dicimebre 2022
SELECT 
    o.fecha,
    o.id_orden,
    SUM(oi.cantidad * oi.precio_unitario) AS subtotal,
    ROUND(SUM(oi.cantidad * oi.precio_unitario) * 1.19, 2) AS total_con_iva
FROM orden_compra o
JOIN orden_item oi ON oi.id_orden = oi.id_orden
WHERE o.fecha BETWEEN '2022-12-01' AND '2022-12-31'
GROUP BY o.id_orden, o.fecha
ORDER BY o.fecha;

-- Usuario con más compras en 2022
SELECT u.nombre, COUNT(o.id_orden) AS total_compras
FROM usuario u
JOIN orden_compra o ON u.id_usuario = o.id_usuario
WHERE o.fecha BETWEEN '2022-01-01' AND '2022-12-31'
GROUP BY u.nombre
ORDER BY total_compras DESC
LIMIT 1;

