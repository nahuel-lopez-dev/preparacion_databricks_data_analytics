-- La dimensión debe tener una sola fila por ID_Producto para no multiplicar las ventas.
-- INNER JOIN conserva coincidencias; LEFT JOIN conserva todas las filas de la izquierda.
SELECT * FROM catalogo.ventas.raw_ventas LIMIT 10;


SELECT * FROM catalogo.ventas.productos_dim LIMIT 10;














SELECT
  v.ID_Venta,
  v.Fecha_Venta,
  v.Total_Venta,
  -- Datos que vienen de la otra tabla
  p.Nombre_Producto_Detallado,
  p.Proveedor
FROM
  catalogo.ventas.raw_ventas AS v
INNER JOIN
  catalogo.ventas.productos_dim AS p
  ON v.ID_Producto = p.ID_Producto;




  SELECT
  v.ID_Venta,
  v.ID_Producto AS Producto_Venta, -- El ID en la venta
  p.ID_Producto AS Producto_Dimension, -- El ID en la dimensión
  p.Proveedor
FROM
  catalogo.ventas.raw_ventas AS v
LEFT JOIN
  catalogo.ventas.productos_dim AS p
  ON v.ID_Producto = p.ID_Producto;
