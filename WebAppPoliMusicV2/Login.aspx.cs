using System;
using System.Configuration;
using System.Data;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebAppPoliMusicV2
{
    public partial class Login : System.Web.UI.Page
    {
        string strConnString = ConfigurationManager.ConnectionStrings["BDD_PoliMusicConnectionString"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Page.IsPostBack)
            {
#if DEBUG
                txtLogin.Text = "Roberth.Jacome";
                txtPassword.Text = "12345678";
                txtPassword.Attributes.Add("value", txtPassword.Text);
                txtPassword.TextMode = TextBoxMode.Password;
#endif
                pnlMessage.Visible = false;
                lblMessage.Text = string.Empty;
            }
        }

        private void ShowError(string message)
        {
            lblMessage.Text = message;
            pnlMessage.Visible = true;
        }

        protected void BtnLogin_Click(object sender, EventArgs e)
        {
            string login = txtLogin.Text;
            string password = txtPassword.Text;

            if (string.IsNullOrEmpty(login) || string.IsNullOrEmpty(password))
            {
                ShowError("Please, write a login/password.");
                return;
            }

            password = Util.Hash.GeneratePasswordHash(password);

            DataTable dtUser = new BLL.User(strConnString).AuthenticateUser(login, password);

            if (dtUser != null && dtUser.Rows.Count > 0)
            {
                Entities.User user = new Entities.User();
                user.ID = Convert.ToInt32(dtUser.Rows[0]["ID_USER"]);
                user.UserName = login;
                user.Photo = dtUser.Rows[0]["USER_PHOTO"].ToString();
                user.Email = dtUser.Rows[0]["EMAIL"].ToString();
                user.Birthday = dtUser.Rows[0]["BIRTHDAY"].ToString();
                user.UserType = Convert.ToInt32(dtUser.Rows[0]["USER_TYPE"]);

                // Guardar en sesión
                Session[Util.Constants.USER] = user;

                // Crear ticket de Forms Authentication
                FormsAuthentication.SetAuthCookie(user.UserName, false);

                // Redirigir (tanto normal como admin van a Song.aspx)
                Response.Redirect("Song.aspx", false);
            }
            else
            {
                ShowError("Login/password incorrect, try again.");
                return;
            }
        }

        protected void LinkButtonNewUser_Click(object sender, EventArgs e)
        {
            Response.Redirect("SignUp.aspx", false);
        }
    }


}
