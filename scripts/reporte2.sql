SELECT
    p.nombre AS producto,
    c.nombre AS cliente,
    ped.fecha,
    d.cantidad AS piezas_vendidas,
    (d.cantidad * d.precio_unitario) AS total_vendido,
    a.nombre AS almacen
FROM pedidos ped
JOIN pedidos_detalle d ON d.id_pedido = ped.id
JOIN productos p ON p.id = d.id_producto
JOIN clientes c ON c.id = ped.id_cliente
JOIN almacenes a ON a.id = ped.id_almacen
WHERE ped.fecha BETWEEN '2025-11-05 00:00:00' AND '2025-11-30 23:59:59'
ORDER BY ped.fecha;