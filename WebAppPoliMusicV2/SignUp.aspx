<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SignUp.aspx.cs" Inherits="WebAppPoliMusicV2.SignUp" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>PoliMusic - Sign Up</title>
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
            padding: 20px 0;
        }

        .signup-container {
            width: 100%;
            max-width: 480px;
            padding: 20px;
        }

        .signup-card {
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
            margin-bottom: 18px;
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

        .form-group label .required {
            color: #ff006e;
        }

        .form-group input[type="text"],
        .form-group input[type="password"],
        .form-group input[type="file"] {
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

        .form-group input[type="file"] {
            padding: 10px 14px;
            font-size: 13px;
        }

        .btn-signup {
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

        .btn-signup:hover {
            transform: translateY(-2px);
            box-shadow: 0 0 30px rgba(0, 217, 255, 0.5);
        }

        .login-link {
            text-align: center;
            margin-top: 20px;
        }

        .login-link span {
            color: #b0b0b0;
            font-size: 14px;
        }

        .login-link a,
        .login-link a:visited {
            color: #00d9ff;
            text-decoration: none;
            font-weight: 600;
            transition: color 0.3s ease;
        }

        .login-link a:hover {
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

        .success-message {
            background: rgba(0, 217, 255, 0.15);
            border: 1px solid rgba(0, 217, 255, 0.4);
            border-radius: 8px;
            padding: 10px 14px;
            margin-top: 15px;
            text-align: center;
            font-size: 14px;
            color: #00d9ff;
        }

        .form-row {
            display: flex;
            gap: 15px;
        }

        .form-row .form-group {
            flex: 1;
        }

        @media (max-width: 480px) {
            .signup-card {
                padding: 30px 20px;
            }

            .logo-text {
                font-size: 28px;
            }

            .form-row {
                flex-direction: column;
                gap: 0;
            }
        }
    </style>
</head>
<body>
    <div class="signup-container">
        <div class="signup-card">
            <div class="logo">
                <div class="logo-text">&#9835; PoliMusic</div>
                <div class="logo-subtitle">Create your account</div>
            </div>

            <div class="divider"></div>

            <form id="formLogin" runat="server">
                <div class="form-group">
                    <label>Username <span class="required">*</span></label>
                    <asp:TextBox ID="txtUserName" runat="server" placeholder="Choose a username" />
                </div>

                <div class="form-group">
                    <label>Email <span class="required">*</span></label>
                    <asp:TextBox ID="txtEmail" runat="server" placeholder="your@email.com" />
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label>Password <span class="required">*</span></label>
                        <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" placeholder="Password" />
                    </div>

                    <div class="form-group">
                        <label>Confirm <span class="required">*</span></label>
                        <asp:TextBox ID="txtConfirmPassword" TextMode="Password" runat="server" placeholder="Confirm" />
                    </div>
                </div>

                <div class="form-group">
                    <label>Birth Date (dd/MM/yyyy)</label>
                    <asp:TextBox ID="txtBirthDate" runat="server" placeholder="01/01/2000" />
                </div>

                <div class="form-group">
                    <label>Photo</label>
                    <asp:FileUpload ID="fupPhoto" runat="server" />
                </div>

                <asp:Button ID="btnSumbit" runat="server" Text="Create Account" OnClick="btnSumbit_Click" CssClass="btn-signup" />

                <div class="login-link">
                    <span>Already have an account? </span>
                    <asp:HyperLink ID="HyperLink1" NavigateUrl="~/Login.aspx" runat="server">Sign In</asp:HyperLink>
                </div>

                <asp:Panel ID="frmConfirmation" Visible="false" Runat="server" CssClass="error-message">
                    <asp:Label id="lblMessage" Runat="server"></asp:Label>
                </asp:Panel>
            </form>
        </div>
    </div>
</body>
</html>
