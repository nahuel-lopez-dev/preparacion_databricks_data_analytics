-- Unity Catalog: dynamic views, filtrado de filas y enmascaramiento de valores.
-- Requiere un grupo de cuenta managers (sustitúyelo por tu grupo autorizado)
-- y usuarios delegados reales de un laboratorio. No concedas acceso a raw_ventas
-- a los consumidores si el acceso debe pasar exclusivamente por estas vistas.
-- La prueba debe hacerse con la identidad de cada consumidor.
USE CATALOG catalogo;
USE SCHEMA ventas;

-- 1. Dynamic view: denegar por defecto a usuarios no autorizados.
CREATE OR REPLACE VIEW ventas_rls AS
SELECT *
FROM catalogo.ventas.raw_ventas
WHERE
    is_account_group_member('managers')
    OR (Region = 'Norte' AND session_user() = 'delegado_norte@empresa.com')
    OR (Region = 'Este' AND session_user() = 'delegado_este@empresa.com');

SELECT * FROM ventas_rls;

-- Simulación pedagógica de Norte, independiente de la vista protegida.
-- Este SELECT es una consulta de prueba del propietario, NO una política de seguridad.
SELECT * FROM catalogo.ventas.raw_ventas WHERE Region = 'Norte';

-- 2. Dynamic view independiente: enmascaramiento de importes sin revelar el valor original.
-- No está combinada con ventas_rls. No la concedas a delegados regionales si también necesitan restricción por Región; combina ambas condiciones en una única vista protegida.
-- NULL indica dato oculto, evitando que un importe artificial (-999) distorsione agregaciones.
CREATE OR REPLACE VIEW ventas_masked AS
SELECT
    ID_Venta,
    ID_Producto,
    Region,
    CASE WHEN is_account_group_member('managers')
         THEN Total_Venta
         ELSE CAST(NULL AS DECIMAL(10,2))
    END AS Total_Venta_Segura
FROM catalogo.ventas.raw_ventas;

SELECT * FROM ventas_masked LIMIT 5;

-- Simulación de la salida para alguien sin permiso (no modifica las vistas).
SELECT ID_Venta,
       CAST(NULL AS DECIMAL(10,2)) AS Total_Venta_Segura
FROM catalogo.ventas.raw_ventas
LIMIT 5;

-- Comprueba acceso con una identidad autorizada y otra no autorizada; el
-- propietario puede consultar la tabla original.
-- Para restricciones sobre la tabla base: Unity Catalog row filters y column masks
-- con funciones SQL; para reglas centralizadas por atributos: ABAC con governed tags.
-- Las dynamic views no equivalen a políticas aplicadas directamente a una tabla.
-- https://docs.databricks.com/aws/en/views/dynamic
-- https://docs.databricks.com/aws/en/data-governance/unity-catalog/filters-and-masks
