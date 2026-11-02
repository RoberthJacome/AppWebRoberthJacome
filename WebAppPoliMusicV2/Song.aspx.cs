using System;
using System.Data;
using System.Text;
using System.Web;
using System.Web.Security;
using System.Configuration;

namespace WebAppPoliMusicV2
{
    public partial class Song : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Verificar si el usuario está autenticado
            if (Session[Util.Constants.USER] == null)
            {
                FormsAuthentication.RedirectToLoginPage();
                return;
            }

            if (!IsPostBack)
            {
                // Verificar si es una petición AJAX para registrar reproducción
                string ajaxAction = Request.QueryString["ajax"];
                if (ajaxAction != null)
                {
                    Response.ContentType = "application/json";
                    Response.Clear();

                    if (ajaxAction == "play")
                    {
                        string idSongStr = Request.QueryString["id"];
                        if (idSongStr != null)
                        {
                            try
                            {
                                int idSong = Convert.ToInt32(idSongStr);
                                BLL.Song bllSong = new BLL.Song();
                                bllSong.RegistrarReproduccion(idSong);
                                Response.Write("{\"success\": true}");
                            }
                            catch (Exception ex)
                            {
                                Response.Write("{\"error\": \"" + ex.Message.Replace("\"", "\\\"") + "\"}");
                            }
                        }
                    }

                    Response.Flush();
                    HttpContext.Current.ApplicationInstance.CompleteRequest();
                    return;
                }
            }
        }

        /// <summary>
        /// Devuelve el username del usuario autenticado
        /// </summary>
        protected string GetUsername()
        {
            if (Session[Util.Constants.USER] != null)
            {
                Entities.User user = (Entities.User)Session[Util.Constants.USER];
                return HttpUtility.HtmlEncode(user.UserName);
            }
            return "";
        }

        /// <summary>
        /// Devuelve true si el usuario es admin
        /// </summary>
        protected bool IsAdmin()
        {
            if (Session[Util.Constants.USER] != null)
            {
                Entities.User user = (Entities.User)Session[Util.Constants.USER];
                return user.UserType == Util.Constants.ID_USER_ADMIN;
            }
            return false;
        }

        /// <summary>
        /// Genera las filas HTML de la tabla de canciones
        /// </summary>
        protected string RenderSongRows()
        {
            try
            {
                BLL.Song bllSong = new BLL.Song();
                DataTable dt = bllSong.ObtenerListaCanciones();

                if (dt == null || dt.Rows.Count == 0)
                {
                    return "";
                }

                StringBuilder sb = new StringBuilder();
                bool admin = IsAdmin();

                for (int i = 0; i < dt.Rows.Count; i++)
                {
                    DataRow row = dt.Rows[i];
                    string idSong = row["ID_SONG"].ToString();
                    string rawSongName = row["SONG_NAME"].ToString();
                    string songName = HttpUtility.HtmlEncode(rawSongName);

                    string rawPath = row["SONG_PATH"] != DBNull.Value ? row["SONG_PATH"].ToString() : "";
                    string resolvedPath = "";
                    try
                    {
                        resolvedPath = ResolveUrl(rawPath);
                        string physicalPath = Server.MapPath(rawPath);
                        if (!System.IO.File.Exists(physicalPath))
                        {
                            resolvedPath = ResolveUrl("~/SongFiles/bensound-adventure.mp3");
                        }
                    }
                    catch
                    {
                        resolvedPath = ResolveUrl("~/SongFiles/bensound-adventure.mp3");
                    }

                    string songPath = HttpUtility.HtmlAttributeEncode(resolvedPath);
                    string plays = row["PLAYS"] != DBNull.Value ? row["PLAYS"].ToString() : "0";
                    string rawArtists = row["ARTISTS"] != DBNull.Value ? row["ARTISTS"].ToString() : "Desconocido";
                    string artists = HttpUtility.HtmlEncode(rawArtists);
                    string rawAlbums = row["ALBUMS"] != DBNull.Value ? row["ALBUMS"].ToString() : "Sin álbum";
                    string albums = HttpUtility.HtmlEncode(rawAlbums);

                    sb.Append("<tr data-index=\"" + i + "\" data-id=\"" + idSong + "\" data-path=\"" + songPath + "\" data-name=\"" + HttpUtility.HtmlAttributeEncode(rawSongName) + "\" data-artist=\"" + HttpUtility.HtmlAttributeEncode(rawArtists) + "\" onclick=\"seleccionarCancion(" + i + ")\">");
                    sb.Append("<td class=\"song-number\">" + (i + 1) + "</td>");
                    sb.Append("<td class=\"song-name\">" + songName + "</td>");
                    sb.Append("<td class=\"song-artists\">" + artists + "</td>");
                    sb.Append("<td class=\"song-albums\">" + albums + "</td>");
                    sb.Append("<td class=\"song-plays\" id=\"plays_" + idSong + "\">" + plays + "</td>");
                    sb.Append("<td>");
                    sb.Append("<button type=\"button\" class=\"btn-play\" onclick=\"tocarCancion(" + i + ", event);\">&#9654; Play</button>");
                    if (admin)
                    {
                        sb.Append("<button type=\"button\" class=\"btn-edit\" onclick=\"editarCancion(" + idSong + ", event);\">&#9998; Editar</button>");
                        sb.Append("<button type=\"button\" class=\"btn-delete\" onclick=\"eliminarCancion(" + idSong + ", event);\">&#128465; Eliminar</button>");
                    }
                    sb.Append("</td>");
                    sb.Append("</tr>");
                }

                return sb.ToString();
            }
            catch (Exception ex)
            {
                return "<tr><td colspan=\"6\" style=\"color:#ff006e; text-align:center;\">Error cargando canciones: " + HttpUtility.HtmlEncode(ex.Message) + "</td></tr>";
            }
        }

        /// <summary>
        /// Devuelve true si hay canciones
        /// </summary>
        protected bool HasSongs()
        {
            try
            {
                BLL.Song bllSong = new BLL.Song();
                DataTable dt = bllSong.ObtenerListaCanciones();
                return dt != null && dt.Rows.Count > 0;
            }
            catch (Exception)
            {
                return false;
            }
        }
    }
}
