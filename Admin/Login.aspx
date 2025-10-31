<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="WebSiteDesign.Admin.Login" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Admin Login | ITCTRLS DIGISOL LLP</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        body {
            background: linear-gradient(to right, #007bff, #6610f2);
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            font-family: 'Segoe UI', sans-serif;
        }

        .login-box {
            background-color: #fff;
            border-radius: 12px;
            box-shadow: 0 5px 30px rgba(0, 0, 0, 0.25);
            padding: 40px;
            width: 400px;
        }

        .login-box h3 {
            text-align: center;
            margin-bottom: 25px;
            color: #007bff;
            font-weight: bold;
        }

        .form-label {
            font-weight: 500;
        }

        .btn-login {
            background-color: #007bff;
            border: none;
            color: white;
            width: 100%;
            transition: background-color 0.3s ease;
        }

        .btn-login:hover {
            background-color: #0056b3;
        }

        .captcha-box {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .captcha-box img {
            border: 1px solid #ccc;
            border-radius: 6px;
            height: 40px;
        }

        .text-danger {
            font-weight: bold;
            text-align: center;
            margin-top: 10px;
        }

        .btn-register {
            background-color: #28a745;
            border: none;
            color: white;
            width: 100%;
        }

        .btn-register:hover {
            background-color: #218838;
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">
        <div class="login-box">
            <h3>Admin Login</h3>

            <!-- Username -->
            <div class="mb-3">
                <label for="txtUsername" class="form-label">Username</label>
                <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" placeholder="Enter Username"></asp:TextBox>
            </div>

            <!-- Password -->
            <div class="mb-3">
                <label for="txtPassword" class="form-label">Password</label>
                <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" placeholder="Enter Password"></asp:TextBox>
            </div>

            <!-- CAPTCHA Section -->
            <div class="mb-3">
                <label class="form-label">Security Check (CAPTCHA)</label>
                <div class="captcha-box">
                    <asp:Image ID="imgCaptcha" runat="server" ImageUrl="~/Admin/CaptchaHandler.ashx" />
                    <button type="button" class="btn btn-outline-secondary btn-sm" onclick="refreshCaptcha()">↻</button>
                </div>
                <asp:TextBox ID="txtCaptcha" runat="server" CssClass="form-control mt-2" placeholder="Enter CAPTCHA text"></asp:TextBox>
            </div>

            <!-- Buttons -->
            <div class="d-grid gap-2">
                <asp:Button ID="btnLogin" runat="server" Text="Login" CssClass="btn btn-login" OnClick="btnLogin_Click" />
                <asp:Button ID="btnRegister" runat="server" Text="Register" CssClass="btn btn-register" OnClick="btnRegister_Click" CausesValidation="False" />
            </div>

            <!-- Message -->
            <asp:Label ID="lblMessage" runat="server" CssClass="text-danger"></asp:Label>
        </div>
    </form>

    <script>
        function refreshCaptcha() {
            document.getElementById('<%= imgCaptcha.ClientID %>').src = 'CaptchaHandler.ashx?' + Math.random();
        }
    </script>
</body>
</html>
