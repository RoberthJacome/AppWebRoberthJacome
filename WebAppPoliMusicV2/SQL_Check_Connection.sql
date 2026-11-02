-- SCRIPT DE DIAGNÓSTICO V2
-- Usa las mismas credenciales que la aplicación
-- 
-- Instrucciones:
-- 1. En SSMS, selecciona: File → Connect to Database Engine
-- 2. Server: localhost,14333
-- 3. Authentication: SQL Server Authentication
-- 4. Login: usr_polimusic
-- 5. Password: Politecnica1
-- 6. Copia y pega este script

-- Ver todos los usuarios
SELECT [ID_USER], [USERNAME], [PASSWORD], [EMAIL], [USER_TYPE]
FROM [BDD_PoliMusic].[dbo].[TBL_USER]
WHERE [USERNAME] = 'Roberth.Jacome';

-- Si el usuario existe, debería mostrar:
-- ID_USER: (algún número)
-- USERNAME: Roberth.Jacome
-- PASSWORD: 7C4A8D09CA3762AF61E59520943DC26494F8941B (después del UPDATE)
-- EMAIL: (correo del usuario)
-- USER_TYPE: 0 (usuario normal)
