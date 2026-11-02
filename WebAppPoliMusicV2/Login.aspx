<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="WebAppPoliMusicV2.Login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>PoliMusic - Login</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #0a0e27 0%, #16213e 50%, #0f3460 100%);
            color: #e0e0e0;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .login-container {
            width: 100%;
            max-width: 420px;
            padding: 20px;
        }

        .login-card {
            background: rgba(15, 52, 96, 0.4);
            border-radius: 20px;
            border: 1px solid rgba(0, 217, 255, 0.2);
            box-shadow: 0 8px 32px rgba(0, 217, 255, 0.15);
            padding: 40px 35px;
        }

        .logo {
            text-align: center;
            margin-bottom: 10px;
        }

        .logo-text {
            font-size: 36px;
            font-weight: bold;
            background: linear-gradient(135deg, #00d9ff, #ff006e);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            letter-spacing: 2px;
        }

        .logo-subtitle {
            color: #b0b0b0;
            font-size: 14px;
            margin-top: 5px;
            letter-spacing: 1px;
        }

        .divider {
            height: 2px;
            background: linear-gradient(to right, transparent, #00d9ff, transparent);
            margin: 25px 0;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            color: #00d9ff;
            font-size: 13px;
            font-weight: 600;
            margin-bottom: 8px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .form-group input[type="text"],
        .form-group input[type="password"] {
            width: 100%;
            padding: 12px 16px;
            background: rgba(10, 14, 39, 0.6);
            border: 1px solid rgba(0, 217, 255, 0.3);
            border-radius: 10px;
            color: #e0e0e0;
            font-size: 15px;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            transition: all 0.3s ease;
            outline: none;
        }

        .form-group input[type="text"]:focus,
        .form-group input[type="password"]:focus {
            border-color: #00d9ff;
            box-shadow: 0 0 15px rgba(0, 217, 255, 0.2);
        }

        .btn-login {
            width: 100%;
            padding: 14px;
            background: linear-gradient(135deg, #00d9ff, #00b8d4);
            color: #000;
            border: none;
            border-radius: 12px;
            font-size: 16px;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 0 20px rgba(0, 217, 255, 0.3);
            text-transform: uppercase;
            letter-spacing: 1px;
            margin-top: 5px;
        }

        .btn-login:hover {
            transform: translateY(-2px);
            box-shadow: 0 0 30px rgba(0, 217, 255, 0.5);
        }

        .signup-link {
            text-align: center;
            margin-top: 20px;
        }

        .signup-link span {
            color: #b0b0b0;
            font-size: 14px;
        }

        .signup-link a,
        .signup-link a:visited {
            color: #00d9ff;
            text-decoration: none;
            font-weight: 600;
            transition: color 0.3s ease;
        }

        .signup-link a:hover {
            color: #ff006e;
            text-decoration: underline;
        }

        .error-message {
            background: rgba(255, 0, 110, 0.15);
            border: 1px solid rgba(255, 0, 110, 0.4);
            border-radius: 8px;
            padding: 10px 14px;
            margin-top: 15px;
            text-align: center;
            font-size: 14px;
            color: #ff4365;
        }

        @media (max-width: 480px) {
            .login-card {
                padding: 30px 20px;
            }

            .logo-text {
                font-size: 28px;
            }
        }
    </style>
</head>
<body>
    <div class="login-container">
        <div class="login-card">
            <div class="logo">
                <div class="logo-text">&#9835; PoliMusic</div>
                <div class="logo-subtitle">Your music, your world</div>
            </div>

            <div class="divider"></div>

            <form id="formLogin" runat="server">
                <div class="form-group">
                    <label>Username</label>
                    <asp:TextBox ID="txtLogin" runat="server" placeholder="Enter your username" />
                </div>

                <div class="form-group">
                    <label>Password</label>
                    <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" placeholder="Enter your password" />
                </div>

                <asp:Button ID="btnLogin" runat="server" Text="Sign In" OnClick="BtnLogin_Click" CssClass="btn-login" />

                <div class="signup-link">
                    <span>Don't have an account? </span>
                    <asp:LinkButton ID="LinkButtonNewUser" runat="server" OnClick="LinkButtonNewUser_Click">Sign Up</asp:LinkButton>
                </div>

                <asp:Panel ID="pnlMessage" runat="server" Visible="false" CssClass="error-message">
                    <asp:Label ID="lblMessage" runat="server"></asp:Label>
                </asp:Panel>
            </form>
        </div>
    </div>
</body>
</html>
