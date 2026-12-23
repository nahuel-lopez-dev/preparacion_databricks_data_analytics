-- JSON semiestructurado: VARIANT es el tipo recomendado en las versiones actuales.
-- PARSE_JSON valida y convierte un STRING; TRY_PARSE_JSON devuelve NULL si no es válido.
-- El operador : navega por el objeto; convertimos escalares al tipo requerido.
WITH Usuarios_JSON AS (
    SELECT '{
      "ID_Usuario": "U-001",
      "Nombre": "Ana García",
      "Email": "ana.garcia@example.com",
      "Regiones_Interes": ["Norte", "Sur", "Este"],
      "Direccion": {"Calle": "Calle Falsa 123", "Ciudad": "Sevilla", "Pais": "España"}
    }' AS datos_usuario_texto
),
Usuarios_Variant AS (
    SELECT datos_usuario_texto, PARSE_JSON(datos_usuario_texto) AS datos_usuario
    FROM Usuarios_JSON
)
SELECT
    datos_usuario_texto,
    datos_usuario,
    datos_usuario:ID_Usuario::STRING AS ID_Usuario,
    datos_usuario:Direccion AS Direccion,
    datos_usuario:Email::STRING AS Email_Usuario,
    datos_usuario:Direccion.Ciudad::STRING AS Ciudad_Residencia,
    datos_usuario:Direccion.Pais::STRING AS Pais_Residencia,
    datos_usuario:Regiones_Interes AS Array_Completo,
    datos_usuario:Regiones_Interes[0]::STRING AS Primera_Region,
    datos_usuario:Regiones_Interes[1]::STRING AS Segunda_Region,
    datos_usuario:Regiones_Interes[2]::STRING AS Tercera_Region
FROM Usuarios_Variant;

-- La ruta VARIANT distingue mayúsculas y minúsculas; el índice del array empieza en 0.
-- Un documento inválido se convierte en NULL con TRY_PARSE_JSON.
SELECT TRY_PARSE_JSON('{"ID_Usuario":') AS documento_invalido;
-- https://docs.databricks.com/aws/en/sql/language-manual/data-types/variant-type
