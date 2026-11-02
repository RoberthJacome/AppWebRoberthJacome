-- ====================================
-- SCRIPT DE DIAGNÓSTICO DE AUTENTICACIÓN
-- ====================================

-- 1. VER TODOS LOS USUARIOS EN LA BD
SELECT 
	[ID_USER],
	[USERNAME],
	[PASSWORD],
	[EMAIL],
	[USER_TYPE],
	[BIRTHDAY],
	[USER_PHOTO]
FROM [TBL_USER]
ORDER BY [USERNAME];

-- 2. BUSCAR ESPECÍFICAMENTE AL USUARIO DE PRUEBA
SELECT 
	[ID_USER],
	[USERNAME],
	[PASSWORD],
	LEN([PASSWORD]) as 'LongitudHash',
	[EMAIL],
	[USER_TYPE]
FROM [TBL_USER]
WHERE [USERNAME] = 'Roberth.Jacome';

-- 3. CALCULAR EL HASH SHA1 DE '12345678' (para comparar)
-- En SQL Server 2016+ puedes usar:
-- SELECT CONVERT(VARCHAR(40), HASHBYTES('SHA1', '12345678'), 2);
-- Resultado esperado: 7C4A8D09CA3762AF61E59520943DC26494F8941B

-- 4. COMPARAR HASHES (prueba si la consulta de login funciona)
-- Reemplaza el hash de abajo con el que obtuviste en el paso anterior
SELECT 
	[ID_USER],
	[USERNAME],
	[PASSWORD],
	[USER_TYPE]
FROM [TBL_USER]
WHERE [USERNAME] = 'Roberth.Jacome' 
  AND UPPER([PASSWORD]) = UPPER('7C4A8D09CA3762AF61E59520943DC26494F8941B');

-- 5. VER LA ESTRUCTURA DE LA TABLA
EXEC sp_help 'TBL_USER';

-- ====================================
-- INSTRUCCIONES:
-- ====================================
-- 1. Ejecuta el paso 1 y verifica que exista el usuario
-- 2. Ejecuta el paso 2 para ver el hash guardado
-- 3. Si el hash NO es "7C4A8D09CA3762AF61E59520943DC26494F8941B", 
--    entonces la contraseña fue hasheada de otra manera
-- 4. Comparte conmigo el HASH que ves en la BD para investigar más
-- ====================================
