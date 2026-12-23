-- Dataset para AI/BI dashboard. Configura importe_minimo como parámetro numérico del dataset.
-- El filtro :importe_minimo funciona antes de la agregación; no sustituye los permisos de datos.
-- Para row filters o column masks por espectador, publica con Individual data permissions
-- y concede acceso al dashboard y a los datos gobernados necesarios.
-- https://docs.databricks.com/aws/en/dashboards/manage/filters/parameters
SELECT
    f.Fecha_Venta,
    f.Region,
    d.Categoria_Producto,
    SUM(f.Total_Venta) as Ventas
FROM catalogo.ventas.fact_ventas f
JOIN catalogo.ventas.dim_producto d
    ON f.ID_Producto_FK = d.ID_Producto_PK
WHERE f.Total_Venta > :importe_minimo
GROUP BY f.Fecha_Venta, d.Categoria_Producto, f.Region
ORDER BY f.Fecha_Venta;
