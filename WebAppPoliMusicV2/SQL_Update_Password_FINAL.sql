-- SCRIPT DE ACTUALIZACIÓN POLIMUSIC
-- Base de datos: BDD_PoliMusic (SQL Server 2025 Express, puerto 14333)
-- Usuario SQL: usr_polimusic / Politecnica1
--
-- Contraseña en texto plano para todos los usuarios de prueba: 12345678
-- Hash SHA-1 generado por Util.Hash.GeneratePasswordHash("12345678"):
-- 7C222FB2927D828AF22F592134E8932480637C0D (longitud: 40 caracteres, cabe en varchar(50))

USE [BDD_PoliMusic];
GO

-- 1. Actualizar contraseñas de todos los usuarios de ejemplo al hash SHA1 correcto
UPDATE [dbo].[TBL_USER]
SET [PASSWORD] = '7C222FB2927D828AF22F592134E8932480637C0D'
WHERE [USERNAME] IN ('Roberth.Jacome', 'userNormal', 'userAdmin', 'username1', 'NickAdmin');
GO

-- 2. Asegurar que las canciones apunten al archivo MP3 existente en /SongFiles
UPDATE [dbo].[TBL_SONG]
SET [SONG_PATH] = '~/SongFiles/bensound-adventure.mp3';
GO

-- 3. Verificación
SELECT [ID_USER], [USERNAME], [PASSWORD], LEN([PASSWORD]) AS HASH_LEN, [EMAIL], [USER_TYPE]
FROM [dbo].[TBL_USER];
GO

SELECT [ID_SONG], [SONG_NAME], [SONG_PATH], [PLAYS]
FROM [dbo].[TBL_SONG];
GO
