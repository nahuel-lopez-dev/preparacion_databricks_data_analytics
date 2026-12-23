Todo el material necesario para el curso de Udemy: Databricks Certified Data Analyst Associate - Preparación

Enlace a Udemy: https://www.udemy.com/course/preparacion-databricks-certified-data-analyst-associate/


![imagen_portada_curso](https://github.com/user-attachments/assets/df65d22d-c0c5-4af6-8ce7-2873e312a60f)

## Prácticas SQL actualizadas

Este repositorio contiene archivos SQL y datos de laboratorio (no notebooks ejecutables de Databricks). Importa o copia las consultas en el editor SQL de Databricks y ejecútalas por bloques, en un SQL warehouse compatible.

1. Ejecuta [crear_catalogo_esquema.sql](queries_para_practicas/crear_catalogo_esquema.sql).
2. Sigue [subiendo_primer_csv.sql](queries_para_practicas/subiendo_primer_csv.sql): crea el volumen `catalogo.ventas.ingesta_curso`, sube `datos_curso/raw_ventas.csv` e ingiere en `catalogo.ventas.raw_ventas`. El CSV contiene tres registros intencionadamente defectuosos que se tratan en la práctica Medallion.
3. Para productos y envíos, sube `productos.csv` y `shoppin_logs.csv` al mismo volumen y ejecuta sus prácticas correspondientes. Evita las rutas antiguas de DBFS FileStore.
4. Usa el catálogo y esquema de prueba de las consultas, y no ejecutes operaciones de reemplazo, restauración o permisos sobre datos de producción.

### Terminología actual

- **Genie Code** (asistente de código); **Genie Agents** (preguntas de negocio con contexto gobernado); **Genie One** (experiencia de exploración y acceso).
- **AI/BI dashboards** y **metric views** de Unity Catalog. Para seguridad por usuario, usa *Individual data permissions* al publicar.
- **Lakeflow Spark Declarative Pipelines**, **Lakeflow Jobs**, **Lakeflow Connect** y **Declarative Automation Bundles**.
- **Unity Catalog**: dynamic views, row filters, column masks, governed tags y ABAC; son mecanismos relacionados, pero distintos.
- **VARIANT** para JSON; liquid clustering para nuevas tablas compatibles, y Z-ORDER para tablas Delta compatibles no clusterizadas.
- COPY INTO sigue disponible para cargas SQL por archivos. Para ingesta incremental de archivos a mayor escala, considera Auto Loader y Lakeflow pipelines.

[Práctica Genie Code](queries_para_practicas/genie_code.sql) · [Glosario de nombres](https://docs.databricks.com/aws/en/resources/product-name-changes) · [Documentación de Genie](https://docs.databricks.com/aws/en/genie) · [AI/BI dashboards](https://docs.databricks.com/aws/en/dashboards/).
