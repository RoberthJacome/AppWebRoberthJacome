-- SCRIPT DE ACTUALIZACIÓN DE CONTRASEÑA V2
-- SON LAS CREDENCIALES CORRECTAS DE LA APLICACIÓN
-- 
-- Instrucciones:
-- 1. En SSMS, selecciona: File → Connect to Database Engine
-- 2. Server name: localhost,14333
-- 3. Authentication: SQL Server Authentication
-- 4. Login: usr_polimusic
-- 5. Password: Politecnica1
-- 6. Click "Connect"
-- 7. Copia y pega TODO este script en una nueva query
-- 8. Presiona F5 para ejecutar

-- Actualizar la contraseña a SHA1 de '12345678'
UPDATE [BDD_PoliMusic].[dbo].[TBL_USER]
SET [PASSWORD] = '7C4A8D09CA3762AF61E59520943DC26494F8941B'
WHERE [USERNAME] = 'Roberth.Jacome';

-- Verificar que se actualizó
SELECT [ID_USER], [USERNAME], [PASSWORD], [EMAIL], [USER_TYPE]
FROM [BDD_PoliMusic].[dbo].[TBL_USER]
WHERE [USERNAME] = 'Roberth.Jacome';

-- Debería mostrar:
-- PASSWORD: 7C4A8D09CA3762AF61E59520943DC26494F8941B
