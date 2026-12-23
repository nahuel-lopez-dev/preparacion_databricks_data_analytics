-- Unity Catalog: comentarios, tags y governed tags.
-- SET TAG / UNSET TAG es la sintaxis actual (DBR 16.1+ y Databricks SQL).
-- El ALTER TABLE ... SET TAGS del vídeo sigue disponible en runtimes compatibles.
-- Para governed tags, además de APPLY TAG y permisos de uso, se requiere ASSIGN.
-- Los tags son metadatos; una etiqueta por sí sola no concede ni deniega acceso.
-- ABAC permite políticas basadas en governed tags definidos y autorizados.

COMMENT ON TABLE catalogo.ventas.ventas_liquid IS 'Tabla de ventas optimizada con liquid clustering';
COMMENT ON COLUMN catalogo.ventas.ventas_liquid.ID_Venta IS 'Identificador de la transacción';
COMMENT ON COLUMN catalogo.ventas.ventas_liquid.Total_Venta IS 'Importe total de la transacción en euros';

SET TAG ON TABLE catalogo.ventas.ventas_liquid `Clasificacion` = `Confidencial`;
SET TAG ON TABLE catalogo.ventas.ventas_liquid `Departamento` = `Ventas`;
SET TAG ON COLUMN catalogo.ventas.ventas_liquid.Total_Venta `KPI` = `True`;
SET TAG ON COLUMN catalogo.ventas.ventas_liquid.Total_Venta `Clasificacion` = `Confidencial`;

-- Consultamos antes de retirar las etiquetas: tabla y columna son objetos distintos.
SELECT * FROM catalogo.information_schema.table_tags
WHERE schema_name = 'ventas' AND table_name = 'ventas_liquid';

SELECT * FROM catalogo.information_schema.column_tags
WHERE schema_name = 'ventas' AND table_name = 'ventas_liquid';

UNSET TAG ON TABLE catalogo.ventas.ventas_liquid `Clasificacion`;
UNSET TAG ON TABLE catalogo.ventas.ventas_liquid `Departamento`;
UNSET TAG ON COLUMN catalogo.ventas.ventas_liquid.Total_Venta `KPI`;
UNSET TAG ON COLUMN catalogo.ventas.ventas_liquid.Total_Venta `Clasificacion`;

-- https://docs.databricks.com/aws/en/database-objects/tags
-- https://docs.databricks.com/aws/en/admin/governed-tags/
