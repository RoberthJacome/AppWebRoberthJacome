<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="WebAppPoliMusicV3.Login" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>PoliMusic - Iniciar Sesión</title>
    <style>
        body {
            background-color: #0b0b12 !important;
            color: #f3f4f6 !important;
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif;
            margin: 0;
            padding: 0;
            display: flex;
            align-items: center;
            justify-content: center;
            height: 100vh;
        }
        .pm-login-container {
            width: 100%;
            max-width: 400px;
            padding: 20px;
            box-sizing: border-box;
        }
        .pm-login-card {
            background-color: #14141f;
            border-radius: 16px;
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.4);
            padding: 40px 30px;
            border: 1px solid rgba(255, 255, 255, 0.05);
            text-align: center;
        }
        .pm-logo {
            font-size: 28px;
            font-weight: 800;
            background: linear-gradient(135deg, #8b5cf6, #ec4899);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            text-decoration: none;
            display: inline-block;
            margin-bottom: 25px;
        }
        .pm-input {
            width: 100%;
            padding: 12px 16px;
            margin-bottom: 16px;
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
        .pm-link-container {
            margin-top: 20px;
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
        }
    </style>
</head>
<body>
    <div class="pm-login-container">
        <div class="pm-login-card">
            <div class="pm-logo">PoliMusic</div>
            <form id="formLogin" runat="server">
                <asp:TextBox ID="txtLogin" runat="server" CssClass="pm-input" placeholder="Username"></asp:TextBox>
                <asp:TextBox ID="txtPassword" runat="server" CssClass="pm-input" TextMode="Password" placeholder="Password"></asp:TextBox>
                <asp:Button ID="btnLogin" runat="server" CssClass="pm-btn" Text="Iniciar Sesión" OnClick="BtnLogin_Click" />
                <div class="pm-link-container">
                    <asp:LinkButton ID="LinkButtonNewUser" runat="server" CssClass="pm-link" OnClick="LinkButtonNewUser_Click">Registrar nuevo usuario</asp:LinkButton>
                </div>
                <asp:Label ID="lblMessage" runat="server" CssClass="pm-error" Text=""></asp:Label>
            </form>
        </div>
    </div>
</body>
</html>