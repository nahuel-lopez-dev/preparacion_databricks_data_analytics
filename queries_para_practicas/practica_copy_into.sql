-- Práctica de COPY INTO: carga idempotente de la dimensión de productos.
-- Ejecuta la preparación del catálogo y sube datos_curso/productos.csv al volumen.
USE CATALOG catalogo;
USE SCHEMA ventas;
CREATE VOLUME IF NOT EXISTS ingesta_curso;

CREATE TABLE IF NOT EXISTS productos_dim (
    ID_Producto STRING,
    Nombre_Producto_Detallado STRING,
    Categoria_Producto STRING,
    Proveedor STRING
) USING DELTA;

COPY INTO catalogo.ventas.productos_dim
FROM '/Volumes/catalogo/ventas/ingesta_curso/'
FILEFORMAT = CSV
FILES = ('productos.csv')
FORMAT_OPTIONS ('header' = 'true', 'inferSchema' = 'false', 'delimiter' = ',')
COPY_OPTIONS ('force' = 'false');

-- Se selecciona un archivo concreto para no ingerir otros CSV del volumen.
SELECT COUNT(*) AS filas, COUNT(DISTINCT ID_Producto) AS productos
FROM catalogo.ventas.productos_dim;
