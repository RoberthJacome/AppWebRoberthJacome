-- ====================================
-- SCRIPT PARA RESETEAR CONTRASEÑA
-- ====================================
-- Este script actualiza Roberth.Jacome con la contraseña '12345678' hasheada con SHA1
-- Hash SHA1 de '12345678' = 7C4A8D09CA3762AF61E59520943DC26494F8941B

UPDATE [TBL_USER]
SET [PASSWORD] = '7C4A8D09CA3762AF61E59520943DC26494F8941B'
WHERE [USERNAME] = 'Roberth.Jacome';

-- Verificar que se actualizó correctamente
SELECT [USERNAME], [PASSWORD], [EMAIL], [USER_TYPE]
FROM [TBL_USER]
WHERE [USERNAME] = 'Roberth.Jacome';
