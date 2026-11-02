using System;
using System.Data;

namespace WebAppPoliMusicV2.BLL
{
    public class Song
    {
        private DAL.Song _dalSong = new DAL.Song();

        /// <summary>
        /// Obtiene la lista de todas las canciones con artistas y álbumes
        /// </summary>
        public DataTable ObtenerListaCanciones()
        {
            try
            {
                return _dalSong.ObtenerCanciones();
            }
            catch (Exception ex)
            {
                throw new Exception("Error al obtener la lista de canciones: " + ex.Message);
            }
        }

        /// <summary>
        /// Obtiene una canción específica
        /// </summary>
        public DataTable ObtenerCancion(int idSong)
        {
            try
            {
                if (idSong <= 0)
                    throw new ArgumentException("ID de canción inválido");

                return _dalSong.ObtenerCancionPorId(idSong);
            }
            catch (Exception ex)
            {
                throw new Exception("Error al obtener la canción: " + ex.Message);
            }
        }

        /// <summary>
        /// Registra una reproducción de canción
        /// </summary>
        public void RegistrarReproduccion(int idSong)
        {
            try
            {
                if (idSong <= 0)
                    throw new ArgumentException("ID de canción inválido");

                _dalSong.IncrementarPlays(idSong);
            }
            catch (Exception ex)
            {
                throw new Exception("Error al registrar reproducción: " + ex.Message);
            }
        }
    }
}
