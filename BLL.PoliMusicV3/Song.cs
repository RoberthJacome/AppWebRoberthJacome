using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace BLL.PoliMusicV3
{
    public class Song
    {
        private string strConnectionString;

        public Song(string strConnString)
        {
            strConnectionString = strConnString;
        }

        public List<EntityLayer.PoliMusicV3.Song> GetAll()
        {
            return new DAL.PoliMusicV3.Song(strConnectionString).GetAll();
        }

        public bool AddPlay(int idSong)
        {
            if (idSong <= 0)
            {
                return false;
            }

            return new DAL.PoliMusicV3.Song(strConnectionString).AddPlay(idSong);
        }
    }
}