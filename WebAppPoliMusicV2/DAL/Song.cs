using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace WebAppPoliMusicV2.DAL
{
    public class Song
    {
        private string _conexion = ConfigurationManager.ConnectionStrings["BDD_PoliMusicConnectionString"].ConnectionString;

        /// <summary>
        /// Obtiene todas las canciones con artistas y álbumes
        /// </summary>
        public DataTable ObtenerCanciones()
        {
            DataTable dt = new DataTable();
            using (SqlConnection conn = new SqlConnection(_conexion))
            {
                string query = @"
                    SELECT 
                        s.ID_SONG,
                        s.SONG_NAME,
                        s.SONG_PATH,
                        ISNULL(s.PLAYS, 0) AS PLAYS,
                        ISNULL((
                            SELECT STUFF(
                                (SELECT DISTINCT ', ' + (a.ARTIST_NAME + ISNULL(' ' + a.ARTIST_LASTNAME, ''))
                                 FROM [TBL_PLAYER] p
                                 INNER JOIN [TBL_ARTIST] a ON p.ID_ARTIST = a.ID_ARTIST
                                 WHERE p.ID_SONG = s.ID_SONG
                                 FOR XML PATH ('')), 1, 2, '')
                        ), 'Desconocido') AS ARTISTS,
                        ISNULL((
                            SELECT STUFF(
                                (SELECT DISTINCT ', ' + alb.TITLE_ALBUM 
                                 FROM [TBL_TRACKLIST] tl
                                 INNER JOIN [TBL_ALBUM] alb ON tl.ID_ALBUM = alb.ID_ALBUM
                                 WHERE tl.ID_SONG = s.ID_SONG
                                 FOR XML PATH ('')), 1, 2, '')
                        ), 'Sin álbum') AS ALBUMS
                    FROM [TBL_SONG] s
                    ORDER BY s.SONG_NAME ASC
                ";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    using (SqlDataAdapter adapter = new SqlDataAdapter(cmd))
                    {
                        adapter.Fill(dt);
                    }
                }
            }
            return dt;
        }

        /// <summary>
        /// Obtiene una canción específica por ID
        /// </summary>
        public DataTable ObtenerCancionPorId(int idSong)
        {
            DataTable dt = new DataTable();
            using (SqlConnection conn = new SqlConnection(_conexion))
            {
                string query = @"
                    SELECT 
                        s.ID_SONG,
                        s.SONG_NAME,
                        s.SONG_PATH,
                        ISNULL(s.PLAYS, 0) AS PLAYS,
                        ISNULL((
                            SELECT STUFF(
                                (SELECT DISTINCT ', ' + (a.ARTIST_NAME + ISNULL(' ' + a.ARTIST_LASTNAME, ''))
                                 FROM [TBL_PLAYER] p
                                 INNER JOIN [TBL_ARTIST] a ON p.ID_ARTIST = a.ID_ARTIST
                                 WHERE p.ID_SONG = s.ID_SONG
                                 FOR XML PATH ('')), 1, 2, '')
                        ), 'Desconocido') AS ARTISTS,
                        ISNULL((
                            SELECT STUFF(
                                (SELECT DISTINCT ', ' + alb.TITLE_ALBUM 
                                 FROM [TBL_TRACKLIST] tl
                                 INNER JOIN [TBL_ALBUM] alb ON tl.ID_ALBUM = alb.ID_ALBUM
                                 WHERE tl.ID_SONG = s.ID_SONG
                                 FOR XML PATH ('')), 1, 2, '')
                        ), 'Sin álbum') AS ALBUMS
                    FROM [TBL_SONG] s
                    WHERE s.ID_SONG = @IdSong
                ";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@IdSong", idSong);
                    using (SqlDataAdapter adapter = new SqlDataAdapter(cmd))
                    {
                        adapter.Fill(dt);
                    }
                }
            }
            return dt;
        }

        /// <summary>
        /// Incrementa el contador de reproducciones de una canción
        /// </summary>
        public void IncrementarPlays(int idSong)
        {
            using (SqlConnection conn = new SqlConnection(_conexion))
            {
                string query = "UPDATE [TBL_SONG] SET PLAYS = ISNULL(PLAYS, 0) + 1 WHERE ID_SONG = @IdSong";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@IdSong", idSong);
                    conn.Open();
                    cmd.ExecuteNonQuery();
                }
            }
        }
    }
}
