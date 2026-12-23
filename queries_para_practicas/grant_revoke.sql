-- Sustituye analistas_curso por un grupo de cuenta dedicado y autorizado.
-- USE CATALOG y USE SCHEMA permiten acceder a contenedores, no leer datos por sí solos.
-- Si el grupo hereda privilegios del esquema/catálogo u otros grupos, revocarlos en la tabla no elimina esas concesiones.
GRANT USE CATALOG ON CATALOG catalogo TO `analistas_curso`;

GRANT USE SCHEMA ON SCHEMA catalogo.ventas TO `analistas_curso`;

GRANT SELECT ON TABLE catalogo.ventas.raw_ventas TO `analistas_curso`;

SHOW GRANTS ON TABLE catalogo.ventas.raw_ventas;

-- Demostración deliberada de exceso de permisos: solo sobre un grupo y tabla de laboratorio. ALL PRIVILEGES no incluye todos los privilegios especiales, p. ej. MANAGE.
GRANT ALL PRIVILEGES ON TABLE catalogo.ventas.raw_ventas TO `analistas_curso`;

SHOW GRANTS ON TABLE catalogo.ventas.raw_ventas;

-- Retirando los permisos peligrosos
REVOKE ALL PRIVILEGES ON TABLE catalogo.ventas.raw_ventas FROM `analistas_curso`;

-- Restaurando solo el SELECT
GRANT SELECT ON TABLE catalogo.ventas.raw_ventas TO `analistas_curso`;

SHOW GRANTS ON TABLE catalogo.ventas.raw_ventas;
