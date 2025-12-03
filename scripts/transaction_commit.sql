START TRANSACTION;

INSERT INTO productos (nombre, descripcion, codigo, precio, id_categoria, id_proveedor, created_by) VALUES
('Cable VGA', 'Cable de video VGA', 'P006', 90, 1, 1, 1),
('Cable HDMI 2m', 'Cable HDMI 2 metros', 'P007', 150, 1, 2, 1),
('Cargador 45W', 'Cargador de 45W', 'P008', 350, 1, 1, 1),
('Módulo GPS', 'Módulo de geolocalización', 'P009', 250, 4, 3, 1),
('Sensor Ultrasonico', 'Sensor de distancia', 'P010', 95, 5, 4, 1),
('Display LCD', 'Pantalla LCD', 'P011', 140, 3, 3, 1),
('Batería LiPo', 'Batería recargable', 'P012', 180, 1, 5, 1),
('Resistencia 10k', 'Resistencia 10k ohms', 'P013', 5, 4, 5, 1),
('Transistor TIP31', 'Transistor NPN', 'P014', 12, 4, 2, 1),
('Módulo Relay', 'Módulo de relevador', 'P015', 45, 4, 2, 1);

COMMIT;
