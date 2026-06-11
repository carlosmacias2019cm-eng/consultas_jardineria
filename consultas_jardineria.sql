-- 1. Listar información básica de las oficinas
SELECT codigo_oficina, ciudad, pais, telefono
FROM oficina;

-- 2. Obtener empleados por oficina
SELECT o.ciudad, e.nombre, e.apellido1, e.apellido2, e.puesto
FROM oficina o
INNER JOIN empleado e ON o.codigo_oficina = e.codigo_oficina
ORDER BY o.ciudad;
-- 3. Agrupar clientes por codigo de oficina
SELECT codigo_empleado_rep_ventas, COUNT(*) AS total_clientes
FROM cliente
GROUP BY codigo_empleado_rep_ventas;

-- 4. Clientes con representantes de ventas
SELECT c.nombre_cliente, e.nombre, e.apellido1, e.apellido2
FROM cliente c
INNER JOIN empleado e 
ON c.codigo_empleado_rep_ventas = e.codigo_empleado;

-- 5. Productos con precio por debajo del promedio
SELECT codigo_producto, nombre, precio_venta
FROM producto
WHERE precio_venta < (
    SELECT AVG(precio_venta)
    FROM producto
);

-- 6. Pedidos pendientes por cliente
SELECT c.nombre_cliente, COUNT(p.codigo_pedido) AS total_pedidos_pendientes
FROM cliente c
INNER JOIN pedido p 
ON c.codigo_cliente = p.codigo_cliente
WHERE p.estado = 'Pendiente'
GROUP BY c.nombre_cliente;

-- 7. Total de productos por categoria
SELECT gama, COUNT(*) AS total_productos
FROM producto
GROUP BY gama;

-- 8. Pedidos realizados en un rango de fechas
SELECT codigo_pedido, fecha_pedido
FROM pedido
WHERE fecha_pedido BETWEEN '2008-01-01' AND '2008-12-31';

-- 9. Pedidos con un valor total superior al promedio
SELECT dp.codigo_pedido, SUM(dp.cantidad * dp.precio_unidad) AS total_pedido
FROM detalle_pedido dp
GROUP BY dp.codigo_pedido
HAVING total_pedido > (
    SELECT AVG(total)
    FROM (
        SELECT SUM(cantidad * precio_unidad) AS total
        FROM detalle_pedido
        GROUP BY codigo_pedido
    ) AS promedio_pedidos
);

-- 10. Productos mas vendidos
SELECT p.nombre, SUM(dp.cantidad) AS total_vendido
FROM producto p
INNER JOIN detalle_pedido dp 
ON p.codigo_producto = dp.codigo_producto
GROUP BY p.nombre
ORDER BY total_vendido DESC;
-- 11. Detalle de un pedido específico
SELECT dp.codigo_pedido, pr.nombre, dp.cantidad, dp.precio_unidad
FROM detalle_pedido dp
INNER JOIN producto pr ON dp.codigo_producto = pr.codigo_producto
WHERE dp.codigo_pedido = 1;

-- 12. Productos más vendidos
SELECT pr.nombre, SUM(dp.cantidad) AS total_vendido
FROM producto pr
INNER JOIN detalle_pedido dp ON pr.codigo_producto = dp.codigo_producto
GROUP BY pr.nombre
ORDER BY total_vendido DESC;

-- 13. Pedidos con valor total superior al promedio
SELECT dp.codigo_pedido, SUM(dp.cantidad * dp.precio_unidad) AS total_pedido
FROM detalle_pedido dp
GROUP BY dp.codigo_pedido
HAVING total_pedido > (
    SELECT AVG(total)
    FROM (
        SELECT SUM(cantidad * precio_unidad) AS total
        FROM detalle_pedido
        GROUP BY codigo_pedido
    ) AS promedio_pedidos
);

-- 14. Clientes sin representante de ventas asignado
SELECT nombre_cliente
FROM cliente
WHERE codigo_empleado_rep_ventas IS NULL;

-- 15. Número total de empleados por oficina
SELECT o.ciudad, COUNT(e.codigo_empleado) AS total_empleados
FROM oficina o
INNER JOIN empleado e ON o.codigo_oficina = e.codigo_oficina
GROUP BY o.ciudad;
-- 16. Pagos realizados en una forma específica
SELECT codigo_cliente, forma_pago, total, fecha_pago
FROM pago
WHERE forma_pago = 'PayPal';

-- 17. Ingresos mensuales
SELECT YEAR(fecha_pago) AS anio, MONTH(fecha_pago) AS mes, SUM(total) AS ingresos_mensuales
FROM pago
GROUP BY YEAR(fecha_pago), MONTH(fecha_pago)
ORDER BY anio, mes;

-- 18. Clientes con múltiples pedidos
SELECT c.nombre_cliente, COUNT(p.codigo_pedido) AS total_pedidos
FROM cliente c
INNER JOIN pedido p ON c.codigo_cliente = p.codigo_cliente
GROUP BY c.nombre_cliente
HAVING total_pedidos > 1;

-- 19. Pedidos con productos agotados
SELECT DISTINCT p.codigo_pedido, pr.nombre, pr.cantidad_en_stock
FROM pedido p
INNER JOIN detalle_pedido dp ON p.codigo_pedido = dp.codigo_pedido
INNER JOIN producto pr ON dp.codigo_producto = pr.codigo_producto
WHERE pr.cantidad_en_stock = 0;

-- 20. Promedio, máximo y mínimo del límite de crédito por país
SELECT pais, 
       AVG(limite_credito) AS promedio_credito,
       MAX(limite_credito) AS maximo_credito,
       MIN(limite_credito) AS minimo_credito
FROM cliente
GROUP BY pais;

-- 21. Historial de transacciones de un cliente
SELECT c.nombre_cliente, p.fecha_pago, p.forma_pago, p.total
FROM cliente c
INNER JOIN pago p ON c.codigo_cliente = p.codigo_cliente
WHERE c.nombre_cliente = 'GoldFish Garden';

-- 22. Empleados sin jefe directo asignado
SELECT nombre, apellido1, apellido2, puesto
FROM empleado
WHERE codigo_jefe IS NULL;

-- 23. Productos cuyo precio supera el promedio de su categoría
SELECT p.nombre, p.gama, p.precio_venta
FROM producto p
WHERE p.precio_venta > (
    SELECT AVG(p2.precio_venta)
    FROM producto p2
    WHERE p2.gama = p.gama
);

-- 24. Promedio de días de entrega por estado
SELECT estado, AVG(DATEDIFF(fecha_entrega, fecha_pedido)) AS promedio_dias_entrega
FROM pedido
WHERE fecha_entrega IS NOT NULL
GROUP BY estado;

-- 25. Clientes por país con más de un pedido
SELECT c.pais, c.nombre_cliente, COUNT(p.codigo_pedido) AS total_pedidos
FROM cliente c
INNER JOIN pedido p ON c.codigo_cliente = p.codigo_cliente
GROUP BY c.pais, c.nombre_cliente
HAVING total_pedidos > 1
ORDER BY c.pais;