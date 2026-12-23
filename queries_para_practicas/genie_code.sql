-- Genie Code, asistente de código de Databricks (nombre anterior en el vídeo).
-- Ejemplo: «Devuelve las transacciones con los tres primeros rankings por región».
-- RANK conserva empates: pueden devolverse más de tres filas por región.
-- Genie Code genera o explica SQL; revisa la consulta antes de ejecutarla.
-- Los Genie Agents son experiencias de preguntas sobre datos de negocio, distintas de Genie Code.
-- https://docs.databricks.com/aws/en/genie-code/
SELECT
    Region,
    ID_Venta,
    ID_Producto,
    Total_Venta,
    RANK() OVER (PARTITION BY Region ORDER BY Total_Venta DESC) AS Ranking_Regional
FROM catalogo.ventas.raw_ventas
WHERE Region IS NOT NULL AND Total_Venta IS NOT NULL
QUALIFY Ranking_Regional <= 3;

-- Si el requisito es un máximo de tres filas por región, utiliza ROW_NUMBER
-- con desempate determinista (ID_Venta es único para estas transacciones).
SELECT
    Region,
    ID_Venta,
    ID_Producto,
    Total_Venta,
    ROW_NUMBER() OVER (
      PARTITION BY Region ORDER BY Total_Venta DESC, ID_Venta
    ) AS Posicion_Regional
FROM catalogo.ventas.raw_ventas
WHERE Region IS NOT NULL AND Total_Venta IS NOT NULL
QUALIFY Posicion_Regional <= 3;
