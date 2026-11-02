using System;
using System.Configuration;
using System.Data;
using System.Text.RegularExpressions;
using System.Globalization;
using System.Web.Security;

namespace WebAppPoliMusicV2
{
    public partial class SignUp : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Page.IsPostBack)
            {
                frmConfirmation.Visible = false;
            }
        }

        private void ShowError(string message)
        {
            lblMessage.Text = message;
            frmConfirmation.Visible = true;
            frmConfirmation.CssClass = "error-message";
        }

        protected void btnSumbit_Click(object sender, EventArgs e)
        {
            string messageValidations = string.Empty;
            string userName = txtUserName.Text;
            string password = txtPassword.Text;
            string confirmPassword = txtConfirmPassword.Text;
            string email = txtEmail.Text;
            string birthday = string.Empty;
            if (txtBirthDate.Text != string.Empty)
            {
                DateTime d;
                if (DateTime.TryParseExact(txtBirthDate.Text, "dd/MM/yyyy", CultureInfo.InvariantCulture, DateTimeStyles.None, out d))
                {
                    birthday = d.ToString("yyyy-MM-dd");
                }
            }
            int type = Util.Constants.ID_USER_NORMAL;

            string newImageName = userName.Replace(" ", string.Empty);

            string strImageFolder = ConfigurationManager.AppSettings["userPhotoPath"];
            string strFileNameExtension = System.IO.Path.GetExtension(fupPhoto.FileName);
            string newFileNameWithExtension = strImageFolder + newImageName + strFileNameExtension;

            Entities.User user = new Entities.User();
            user.UserName = userName;
            user.Email = email;
            user.Password = password;
            user.Birthday = birthday;
            user.UserType = type;
            user.Photo = newFileNameWithExtension;

            string strConnString = ConfigurationManager.ConnectionStrings["BDD_PoliMusicConnectionString"].ConnectionString;

            // Validaciones de campos requeridos
            messageValidations = UserFieldsRequiredValidations(user, confirmPassword);
            if (messageValidations != string.Empty)
            {
                ShowError(messageValidations);
                return;
            }

            // Validaciones de duplicados
            messageValidations = new BLL.User(strConnString).ValidationsDuplicated(user);
            if (messageValidations != string.Empty)
            {
                ShowError(messageValidations);
                return;
            }

            // Guardar imagen
            if (fupPhoto.HasFile)
            {
                messageValidations = new FileManagement().SaveImageOnServer(fupPhoto, strImageFolder, newImageName);
            }
            else
            {
                messageValidations = new FileManagement().SaveDefaultImageOnServer(strImageFolder, newImageName);
                user.Photo += ".jpg";
            }
            if (messageValidations != string.Empty)
            {
                ShowError(messageValidations);
                return;
            }

            // Hashear contraseña y guardar
            user.Password = Util.Hash.GeneratePasswordHash(password);
            new BLL.User(strConnString).Save(user);

            // Auto-login después del registro: obtener el usuario recién creado
            DataTable dtUser = new BLL.User(strConnString).AuthenticateUser(user.UserName, user.Password);
            if (dtUser != null && dtUser.Rows.Count > 0)
            {
                user.ID = Convert.ToInt32(dtUser.Rows[0]["ID_USER"]);
            }

            Session[Util.Constants.USER] = user;
            FormsAuthentication.SetAuthCookie(user.UserName, false);
            Response.Redirect("Song.aspx", false);
        }

        public string UserFieldsRequiredValidations(Entities.User user, string confirmPassword)
        {
            if (user.UserName == string.Empty)
            {
                return "Username is required!";
            }
            if (user.Email == string.Empty)
            {
                return "Email is required!";
            }
            if (user.Password == string.Empty)
            {
                return "Password is required!";
            }
            if (user.Password != confirmPassword)
            {
                return "Passwords do not match!";
            }
            if (!IsValidEmail(user.Email))
            {
                return "Email is not valid!";
            }
            return string.Empty;
        }

        public static bool IsValidEmail(string email)
        {
            if (email == string.Empty || email.Replace(" ", "") == string.Empty)
                return false;

            try
            {
                return Regex.IsMatch(email,
                    @"^[^@\s]+@[^@\s]+\.[^@\s]+$",
                    RegexOptions.IgnoreCase);
            }
            catch (Exception)
            {
                return false;
            }
        }
    }

}
