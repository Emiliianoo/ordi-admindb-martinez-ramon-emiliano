SELECT 
    p.nombre AS producto,
    SUM(d.cantidad) AS piezas_vendidas,
    SUM(d.cantidad * d.precio_unitario) AS total_venta
FROM pedidos_detalle d
JOIN pedidos ped ON ped.id = d.id_pedido
JOIN productos p ON p.id = d.id_producto
WHERE ped.fecha BETWEEN '2025-11-01 00:00:00' AND '2025-11-30 23:59:59'
GROUP BY p.id
ORDER BY piezas_vendidas DESC
LIMIT 3;
