CREATE ROLE rol_admin;
CREATE ROLE rol_almacenista;
CREATE ROLE rol_auxiliar;

-- Admin: leer, escribir, modificar, borrar
GRANT SELECT, INSERT, UPDATE, DELETE ON martinez_ramon_emiliano.* TO rol_admin;

-- Almacenista: escribir y leer
GRANT SELECT, INSERT, UPDATE ON martinez_ramon_emiliano.* TO rol_almacenista;

-- Auxiliar: solo leer
GRANT SELECT ON martinez_ramon_emiliano.* TO rol_auxiliar;

-- USUARIOS PARA EJEMPLO
CREATE USER 'admin1'@'%' IDENTIFIED BY 'Admin123';
GRANT rol_admin TO admin1;

CREATE USER 'almacen1'@'%' IDENTIFIED BY 'Almacen123';
GRANT rol_almacenista TO almacen1;

CREATE USER 'aux1'@'%' IDENTIFIED BY 'Aux123';
GRANT rol_auxiliar TO aux1;
