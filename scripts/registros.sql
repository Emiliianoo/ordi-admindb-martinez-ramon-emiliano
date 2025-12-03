-- CATEGORÍAS
INSERT INTO categorias (nombre, created_by) VALUES
('Cables', 1),
('Adaptadores', 1),
('Pantallas', 1),
('Chips', 1),
('Sensores', 1);

-- PROVEEDORES
INSERT INTO proveedores (nombre, telefono, created_by) VALUES
('ElectroMX', '9991112233', 1),
('TechParts', '9982223344', 1),
('YucaRef', '9975552211', 1),
('GlobalComp', '9967775533', 1),
('RefaPlus', '9958884433', 1);

-- EMPLEADOS
INSERT INTO empleados (nombre, rol, created_by) VALUES
('Emiliano', 'admin', 1),
('Juan', 'almacenista', 1),
('Alex', 'auxiliar', 1),
('Kevin', 'almacenista', 1),
('Eliam', 'auxiliar', 1);

-- CLIENTES
INSERT INTO clientes (nombre, telefono, created_by) VALUES
('CompuShop', '999112233', 1),
('TecnoStore', '998334455', 1),
('MegaElectro', '997665544', 1),
('ByteMarket', '996889900', 1),
('ElectroCity', '995776655', 1);

-- ALMACENES
INSERT INTO almacenes (nombre, ciudad, created_by) VALUES
('Central', 'Mérida', 1),
('Norte', 'Monterrey', 1),
('Occidente', 'Guadalajara', 1),
('Sureste', 'Cancún', 1),
('CDMX', 'Ciudad de México', 1);

-- PRODUCTOS
INSERT INTO productos (nombre, descripcion, codigo, precio, id_categoria, id_proveedor, created_by) VALUES
('Cable USB C', 'Cable de carga USB C', 'P001', 120, 1, 1, 1),
('Adaptador HDMI', 'Adaptador HDMI a HDMI', 'P002', 180, 2, 2, 1),
('Pantalla OLED', 'Pantalla de repuesto OLED', 'P003', 900, 3, 3, 1),
('Sensor PIR', 'Sensor de movimiento PIR', 'P004', 70, 5, 4, 1),
('Chip ESP32', 'Microcontrolador WiFi/Bluetooth', 'P005', 150, 4, 5, 1);

-- PEDIDOS
INSERT INTO pedidos (id_cliente, fecha, total, id_almacen, created_by) VALUES
(1, '2025-11-05 10:15:00', 600.00, 1, 1),
(2, '2025-11-10 14:30:00', 900.00, 1, 1),
(3, '2025-11-20 09:45:00', 450.00, 2, 1),
(4, '2025-11-25 18:20:00', 300.00, 3, 1),
(5, '2025-11-28 23:50:00', 750.00, 1, 1);

-- DETALLE DE PEDIDOS
INSERT INTO pedidos_detalle (id_pedido, id_producto, cantidad, precio_unitario, created_by) VALUES
(1, 1, 2, 120.00, 1), -- 2 cables USB C
(1, 2, 1, 180.00, 1), -- 1 adaptador
(2, 3, 1, 900.00, 1), -- 1 pantalla OLED
(3, 1, 1, 120.00, 1),
(3, 5, 2, 150.00, 1),
(4, 4, 3, 70.00, 1),
(5, 1, 3, 120.00, 1),
(5, 2, 1, 180.00, 1);

-- MOVIMIENTOS DE INVENTARIO (entradas/salidas)
INSERT INTO inventarios_movimientos (id_producto, id_empleado, id_almacen, tipo_movimiento, cantidad, fecha, created_by) VALUES
(1, 2, 1, 'entrada', 50, '2025-11-01 08:00:00', 1),
(1, 2, 1, 'salida',  5, '2025-11-05 10:00:00', 1),
(2, 2, 1, 'entrada', 30, '2025-11-02 09:00:00', 1),
(3, 2, 1, 'entrada', 10, '2025-11-08 12:00:00', 1),
(4, 3, 3, 'entrada', 40, '2025-11-15 15:00:00', 1);
