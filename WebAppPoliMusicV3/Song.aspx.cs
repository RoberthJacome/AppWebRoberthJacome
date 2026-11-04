using System;
using System.Collections.Generic;
using System.Configuration;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebAppPoliMusicV3
{
    public partial class Song : System.Web.UI.Page
    {
        string strConnString = ConfigurationManager.ConnectionStrings["BDD_PoliMusicConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // Protección de página: verifica si el usuario ha iniciado sesión
            if (Session[EntityLayer.PoliMusicV3.Util.Constants.USER] == null)
            {
                Response.Redirect("~/Login", true);
                return;
            }

            if (!IsPostBack)
            {
                LoadSongs();
            }
        }

        private void LoadSongs()
        {
            try
            {
                BLL.PoliMusicV3.Song bllSong = new BLL.PoliMusicV3.Song(strConnString);
                List<EntityLayer.PoliMusicV3.Song> songs = bllSong.GetAll();

                if (songs != null && songs.Count > 0)
                {
                    rptSongs.DataSource = songs;
                    rptSongs.DataBind();
                    rptSongs.Visible = true;
                    pnlEmpty.Visible = false;
                }
                else
                {
                    rptSongs.Visible = false;
                    pnlEmpty.Visible = true;
                }
            }
            catch (Exception)
            {
                // Ante cualquier error, oculta la tabla y muestra el panel de vacío con mensaje genérico
                rptSongs.Visible = false;
                pnlEmpty.Visible = true;
            }
        }

        protected string ResolveSongUrl(object songPathObj)
        {
            if (songPathObj == null || songPathObj == DBNull.Value)
            {
                return string.Empty;
            }

            string path = songPathObj.ToString().Trim();
            if (string.IsNullOrEmpty(path))
            {
                return string.Empty;
            }

            // Si ya es una URL absoluta (http/https), devolverla tal cual
            if (path.StartsWith("http://", StringComparison.OrdinalIgnoreCase) ||
                path.StartsWith("https://", StringComparison.OrdinalIgnoreCase))
            {
                return path;
            }

            // Si ya empieza con "~/", resolverla con ResolveUrl
            if (path.StartsWith("~/"))
            {
                return ResolveUrl(path);
            }

            // Si empieza con "SongFiles/" o "/SongFiles/", normalizarla
            if (path.StartsWith("SongFiles/", StringComparison.OrdinalIgnoreCase))
            {
                return ResolveUrl("~/" + path);
            }
            if (path.StartsWith("/SongFiles/", StringComparison.OrdinalIgnoreCase))
            {
                return ResolveUrl("~" + path);
            }

            // Si solo es el nombre del archivo, anteponer "~/SongFiles/"
            return ResolveUrl("~/SongFiles/" + path);
        }

        [System.Web.Services.WebMethod]
        public static bool RegisterPlay(int idSong)
        {
            try
            {
                string connString = ConfigurationManager.ConnectionStrings["BDD_PoliMusicConnectionString"].ConnectionString;
                BLL.PoliMusicV3.Song bllSong = new BLL.PoliMusicV3.Song(connString);
                return bllSong.AddPlay(idSong);
            }
            catch (Exception)
            {
                return false;
            }
        }
    }
}