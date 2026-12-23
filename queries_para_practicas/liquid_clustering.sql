-- Liquid clustering es la estrategia actual recomendada para nuevas tablas compatibles.
-- No se combina con ZORDER ni particionado tradicional. En tablas gestionadas compatibles,
-- CLUSTER BY AUTO selecciona claves automáticamente con predictive optimization.
USE catalogo.ventas;

-- Creación de tabla con Liquid Clustering activado
CREATE OR REPLACE TABLE catalogo.ventas.ventas_liquid
CLUSTER BY (ID_Producto, Region) -- Claves de clustering explícitas
AS
SELECT * FROM catalogo.ventas.raw_ventas;

SELECT * FROM catalogo.ventas.ventas_liquid;

-- Mantenimiento incremental
OPTIMIZE catalogo.ventas.ventas_liquid;

-- Cambiar las claves no reescribe inmediatamente todos los archivos históricos.
ALTER TABLE catalogo.ventas.ventas_liquid
CLUSTER BY (ID_Producto, Region, Fecha_Venta);
-- Opcional, en runtimes compatibles: OPTIMIZE catalogo.ventas.ventas_liquid FULL;
