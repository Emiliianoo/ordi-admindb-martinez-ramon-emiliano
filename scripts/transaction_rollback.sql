START TRANSACTION;

INSERT INTO productos (nombre, descripcion, codigo, precio, id_categoria, id_proveedor, created_by) VALUES
('ProductoDuplicado', 'Debe fallar por código repetido', 'P001', 100, 1, 1, 1);
-- El error intencional es:
-- El código 'P001' ya existe en la tabla productos.
-- Esto provoca violación de UNIQUE y por eso haremos ROLLBACK.

ROLLBACK;
