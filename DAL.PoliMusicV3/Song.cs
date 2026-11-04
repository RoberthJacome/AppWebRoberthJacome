using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;

namespace DAL.PoliMusicV3
{
    public class Song
    {
        private string strConnectionString;

        public Song(string strConnString)
        {
            strConnectionString = strConnString;
        }

        // Obtiene todas las canciones con sus artistas y álbumes correspondientes
        public List<EntityLayer.PoliMusicV3.Song> GetAll()
        {
            List<EntityLayer.PoliMusicV3.Song> songs = new List<EntityLayer.PoliMusicV3.Song>();

            using (SqlConnection con = new SqlConnection(strConnectionString))
            {
                string query = "SELECT s.[ID_SONG], s.[SONG_NAME], s.[SONG_PATH], ISNULL(s.[PLAYS], 0) AS [PLAYS], " +
                               "(SELECT STRING_AGG(RTRIM(a.[ARTIST_NAME] + ' ' + ISNULL(a.[ARTIST_LASTNAME], '')), ', ') " +
                               " FROM [TBL_PLAYER] p INNER JOIN [TBL_ARTIST] a ON p.[ID_ARTIST] = a.[ID_ARTIST] " +
                               " WHERE p.[ID_SONG] = s.[ID_SONG]) AS [ArtistNames], " +
                               "(SELECT TOP 1 al.[TITLE_ALBUM] " +
                               " FROM [TBL_TRACKLIST] tl INNER JOIN [TBL_ALBUM] al ON tl.[ID_ALBUM] = al.[ID_ALBUM] " +
                               " WHERE tl.[ID_SONG] = s.[ID_SONG]) AS [AlbumTitle] " +
                               "FROM [TBL_SONG] s " +
                               "ORDER BY s.[ID_SONG]";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    con.Open();
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        while (reader.Read())
                        {
                            EntityLayer.PoliMusicV3.Song song = new EntityLayer.PoliMusicV3.Song();
                            song.IdSong = Convert.ToInt32(reader["ID_SONG"]);
                            song.SongName = reader["SONG_NAME"] != DBNull.Value ? reader["SONG_NAME"].ToString() : string.Empty;
                            song.SongPath = reader["SONG_PATH"] != DBNull.Value ? reader["SONG_PATH"].ToString() : string.Empty;
                            song.Plays = Convert.ToInt32(reader["PLAYS"]);
                            song.ArtistNames = reader["ArtistNames"] != DBNull.Value ? reader["ArtistNames"].ToString() : string.Empty;
                            song.AlbumTitle = reader["AlbumTitle"] != DBNull.Value ? reader["AlbumTitle"].ToString() : string.Empty;

                            songs.Add(song);
                        }
                    }
                }
            }

            return songs;
        }

        // Incrementa en 1 las reproducciones de una canción y devuelve true si se afectó al menos una fila
        public bool AddPlay(int idSong)
        {
            using (SqlConnection con = new SqlConnection(strConnectionString))
            {
                using (SqlCommand cmd = new SqlCommand())
                {
                    cmd.CommandText = "UPDATE [TBL_SONG] SET [PLAYS] = ISNULL([PLAYS], 0) + 1 WHERE [ID_SONG] = @ID_SONG";
                    cmd.Parameters.AddWithValue("@ID_SONG", idSong);
                    cmd.Connection = con;
                    con.Open();

                    int rowsAffected = cmd.ExecuteNonQuery();
                    return rowsAffected > 0;
                }
            }
        }
    }
}