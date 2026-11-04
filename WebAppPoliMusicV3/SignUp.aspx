<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SignUp.aspx.cs" Inherits="WebAppPoliMusicV3.SignUp" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>PoliMusic - Registro de Usuario</title>
    <style>
        body {
            background-color: #0b0b12 !important;
            color: #f3f4f6 !important;
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif;
            margin: 0;
            padding: 40px 0;
            display: flex;
            align-items: center;
            justify-content: center;
            min-height: 100vh;
            box-sizing: border-box;
        }
        .pm-signup-container {
            width: 100%;
            max-width: 480px;
            padding: 20px;
            box-sizing: border-box;
        }
        .pm-signup-card {
            background-color: #14141f;
            border-radius: 16px;
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.4);
            padding: 35px 30px;
            border: 1px solid rgba(255, 255, 255, 0.05);
        }
        .pm-logo {
            font-size: 28px;
            font-weight: 800;
            background: linear-gradient(135deg, #8b5cf6, #ec4899);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            text-decoration: none;
            display: block;
            text-align: center;
            margin-bottom: 25px;
        }
        .pm-form-group {
            margin-bottom: 16px;
        }
        .pm-label {
            display: block;
            font-size: 13px;
            color: #9ca3af;
            margin-bottom: 6px;
            font-weight: 500;
        }
        .pm-input, .pm-fileupload {
            width: 100%;
            padding: 12px 16px;
            background-color: rgba(255, 255, 255, 0.05);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 8px;
            color: #fff;
            font-size: 14px;
            box-sizing: border-box;
            transition: border-color 0.2s, box-shadow 0.2s;
        }
        .pm-input:focus {
            outline: none;
            border-color: #8b5cf6;
            box-shadow: 0 0 0 3px rgba(139, 92, 246, 0.2);
        }
        .pm-input::placeholder {
            color: #6b7280;
        }
        .pm-fileupload {
            padding: 8px;
            color: #9ca3af;
        }
        .pm-btn {
            width: 100%;
            padding: 12px;
            background: linear-gradient(135deg, #8b5cf6, #ec4899);
            color: #fff;
            border: none;
            border-radius: 8px;
            font-size: 15px;
            font-weight: 600;
            cursor: pointer;
            box-shadow: 0 4px 15px rgba(139, 92, 246, 0.4);
            transition: transform 0.2s, box-shadow 0.2s;
            margin-top: 10px;
        }
        .pm-btn:hover {
            transform: translateY(-1px);
            box-shadow: 0 6px 20px rgba(236, 72, 153, 0.5);
        }
        .pm-footer-links {
            margin-top: 20px;
            text-align: center;
        }
        .pm-link {
            color: #9ca3af;
            font-size: 14px;
            text-decoration: none;
            transition: color 0.2s;
        }
        .pm-link:hover {
            color: #fff;
            text-decoration: underline;
        }
        .pm-error {
            display: block;
            margin-top: 15px;
            font-size: 13px;
            color: #f87171 !important;
            text-align: center;
        }
    </style>
</head>
<body>
    <div class="pm-signup-container">
        <div class="pm-signup-card">
            <div class="pm-logo">PoliMusic</div>
            <form id="formLogin" runat="server">
                <div class="pm-form-group">
                    <asp:Label AssociatedControlID="txtUserName" runat="server" CssClass="pm-label" Text="User name*"></asp:Label>
                    <asp:TextBox ID="txtUserName" runat="server" CssClass="pm-input" placeholder="Ingrese su usuario"></asp:TextBox>
                </div>
                <div class="pm-form-group">
                    <asp:Label AssociatedControlID="txtEmail" runat="server" CssClass="pm-label" Text="Email*"></asp:Label>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="pm-input" placeholder="correo@ejemplo.com"></asp:TextBox>
                </div>
                <div class="pm-form-group">
                    <asp:Label AssociatedControlID="txtPassword" runat="server" CssClass="pm-label" Text="Password*"></asp:Label>
                    <asp:TextBox ID="txtPassword" runat="server" CssClass="pm-input" TextMode="Password" placeholder="••••••••"></asp:TextBox>
                </div>
                <div class="pm-form-group">
                    <asp:Label AssociatedControlID="txtConfirmPassword" runat="server" CssClass="pm-label" Text="Confirm Password*"></asp:Label>
                    <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="pm-input" TextMode="Password" placeholder="••••••••"></asp:TextBox>
                </div>
                <div class="pm-form-group">
                    <asp:Label AssociatedControlID="txtBirthDate" runat="server" CssClass="pm-label" Text="Birth Date (dd/MM/yyyy)"></asp:Label>
                    <asp:TextBox ID="txtBirthDate" runat="server" CssClass="pm-input" placeholder="dd/MM/yyyy"></asp:TextBox>
                </div>
                <div class="pm-form-group">
                    <asp:Label AssociatedControlID="fupPhoto" runat="server" CssClass="pm-label" Text="Photo"></asp:Label>
                    <asp:FileUpload ID="fupPhoto" runat="server" CssClass="pm-fileupload" />
                </div>

                <asp:Button ID="btnSumbit" runat="server" CssClass="pm-btn" Text="Registrarse" OnClick="btnSumbit_Click" />

                <div class="pm-footer-links">
                    <asp:HyperLink ID="HyperLink1" NavigateUrl="~/Login.aspx" runat="server" CssClass="pm-link">Volver al Login</asp:HyperLink>
                </div>

                <asp:Panel ID="frmConfirmation" Visible="true" Runat="server">
                    <asp:Label id="lblMessage" runat="server" CssClass="pm-error" Text=""></asp:Label>
                </asp:Panel>
            </form>
        </div>
    </div>
</body>
</html>