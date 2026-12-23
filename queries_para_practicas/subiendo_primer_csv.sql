-- Ingesta inicial en Unity Catalog. Ejecuta crear_catalogo_esquema.sql primero.
-- Crea el volumen gestionado y sube datos_curso/raw_ventas.csv desde Catalog Explorer.
USE CATALOG catalogo;
USE SCHEMA ventas;

CREATE VOLUME IF NOT EXISTS ingesta_curso;

-- La tabla Bronze conserva los identificadores como STRING: P001 es un producto,
-- y algunas filas del CSV tienen todos los campos empaquetados en ID_Venta.
-- La práctica medallon.sql recupera esas filas; no las descartamos aquí.
CREATE TABLE IF NOT EXISTS raw_ventas (
  ID_Venta STRING,
  Fecha_Venta DATE,
  ID_Producto STRING,
  Nombre_Producto STRING,
  Categoria_Producto STRING,
  Cantidad INT,
  Precio_Unitario DECIMAL(10,2),
  Total_Venta DECIMAL(10,2),
  Region STRING,
  Canal_Venta STRING
) USING DELTA;

-- COPY INTO es idempotente por archivo si force=false, no por ID de venta.
-- Mantener la carga inicial separada de las transformaciones de negocio.
-- Si ya creaste una tabla con otro esquema en el vídeo, usa un entorno de laboratorio
-- compatible; CREATE TABLE IF NOT EXISTS no cambia una tabla existente.
COPY INTO catalogo.ventas.raw_ventas
FROM (
  SELECT ID_Venta,
         TRY_CAST(Fecha_Venta AS DATE) AS Fecha_Venta,
         ID_Producto, Nombre_Producto, Categoria_Producto,
         TRY_CAST(Cantidad AS INT) AS Cantidad,
         TRY_CAST(Precio_Unitario AS DECIMAL(10,2)) AS Precio_Unitario,
         TRY_CAST(Total_Venta AS DECIMAL(10,2)) AS Total_Venta,
         Region, Canal_Venta
  FROM '/Volumes/catalogo/ventas/ingesta_curso/'
)
FILEFORMAT = CSV
FILES = ('raw_ventas.csv')
FORMAT_OPTIONS ('header' = 'true', 'inferSchema' = 'false', 'mode' = 'PERMISSIVE')
COPY_OPTIONS ('force' = 'false');

SELECT COUNT(*) AS filas_raw,
       COUNT_IF(Fecha_Venta IS NULL) AS filas_a_revisar
FROM catalogo.ventas.raw_ventas;

-- Alternativa actual para inspeccionar archivos sin crear una tabla:
-- SELECT * FROM read_files('/Volumes/catalogo/ventas/ingesta_curso/raw_ventas.csv',
--                          format => 'csv', header => true);
-- COPY INTO sigue siendo útil para cargas SQL sencillas. Para ingestas recurrentes
-- a escala, considera Auto Loader con Lakeflow Spark Declarative Pipelines.
-- https://docs.databricks.com/aws/en/ingestion/cloud-object-storage/copy-into/
