-- OPTIMIZE ... ZORDER BY sigue siendo válido en tablas Delta no clusterizadas.
-- Para nuevos diseños Databricks recomienda liquid clustering.
-- No ejecutes ZORDER sobre una tabla con CLUSTER BY; usa una tabla de laboratorio separada.
DESCRIBE DETAIL catalogo.ventas.raw_ventas;

USE catalogo.ventas;

-- Paso 1: Compactar (OPTIMIZE)
-- Paso 2: Colocar datos juntos (ZORDER BY)

OPTIMIZE catalogo.ventas.raw_ventas
ZORDER BY (Region, Categoria_Producto);

SELECT * FROM catalogo.ventas.raw_ventas
WHERE Region = 'Sur'
AND Categoria_Producto = 'Electronica';
