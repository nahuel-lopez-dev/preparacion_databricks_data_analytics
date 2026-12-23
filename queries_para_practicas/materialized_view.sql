-- Requiere un SQL warehouse Pro o Serverless y permisos en Unity Catalog.
-- Lakeflow pipelines gestiona el procesamiento de la vista materializada; el refresco puede ser incremental o completo.
-- No confundas una vista estándar con una dynamic view, que aplica seguridad según la identidad.
USE CATALOG catalogo;
USE SCHEMA ventas;

-- Copia independiente: la demostración no modifica Bronze.
CREATE OR REPLACE TABLE catalogo.ventas.lab_ventas_vistas AS
SELECT * FROM catalogo.ventas.raw_ventas;

SELECT Categoria_Producto, SUM(Total_Venta) as Ventas_Totales
FROM catalogo.ventas.lab_ventas_vistas
GROUP BY Categoria_Producto;

-- Vista estándar: evalúa la consulta sobre la fuente al consultarla.
CREATE OR REPLACE VIEW vista_estandar_resumen AS
SELECT Categoria_Producto, SUM(Total_Venta) as Ventas_Totales
FROM catalogo.ventas.lab_ventas_vistas
GROUP BY Categoria_Producto;

-- Vista materializada: almacena el resultado y se actualiza mediante refresh.
CREATE OR REPLACE MATERIALIZED VIEW vista_materializada_resumen AS
SELECT Categoria_Producto, SUM(Total_Venta) as Ventas_Totales
FROM catalogo.ventas.lab_ventas_vistas
GROUP BY Categoria_Producto;

-- ESTÁNDAR
SELECT * FROM vista_estandar_resumen ORDER BY Categoria_Producto;
-- MATERIALIZADA
SELECT * FROM vista_materializada_resumen ORDER BY Categoria_Producto;

-- Insertamos una nueva fila de datos
INSERT INTO catalogo.ventas.lab_ventas_vistas(ID_Venta, Fecha_Venta, Categoria_Producto, Total_Venta, Region, Canal_Venta)
VALUES ('TEST-999', current_date(), 'Electronica', 1000000.00, 'Norte', 'Online');

-- La vista estándar refleja la fuente al consultarla. La materializada conserva su último refresh salvo que se programe o configure por cambios.
SELECT * FROM vista_estandar_resumen WHERE Categoria_Producto = 'Electronica';
SELECT * FROM vista_materializada_resumen WHERE Categoria_Producto = 'Electronica';

-- REFRESCAMOS
REFRESH MATERIALIZED VIEW vista_materializada_resumen;

-- Ahora si vemos los nuevos datos
SELECT * FROM vista_materializada_resumen WHERE Categoria_Producto = 'Electronica';

DELETE FROM catalogo.ventas.lab_ventas_vistas WHERE ID_Venta = 'TEST-999';
-- DROP VIEW vista_estandar_resumen
-- DROP MATERIALIZED VIEW vista_materializada_resumen
-- Refresca también después de limpiar la fila de prueba.
REFRESH MATERIALIZED VIEW vista_materializada_resumen;
