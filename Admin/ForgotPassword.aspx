<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ForgotPassword.aspx.cs" Inherits="WebSiteDesign.Admin.ForgotPassword" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Forgot Password | ITCTRLS DIGISOL LLP</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server" class="container mt-5">
        <div class="card p-4 shadow w-50 mx-auto">
            <h3 class="text-center text-primary mb-3">Reset Password</h3>
            <asp:Label runat="server" ID="lblMsg" CssClass="text-danger"></asp:Label>

            <div class="mb-3">
                <asp:TextBox runat="server" ID="txtUsername" CssClass="form-control" placeholder="Enter your Username"></asp:TextBox>
            </div>
            <div class="mb-3">
                <asp:TextBox runat="server" ID="txtNewPassword" TextMode="Password" CssClass="form-control" placeholder="New Password"></asp:TextBox>
            </div>
            <div class="mb-3">
                <asp:TextBox runat="server" ID="txtConfirmPassword" TextMode="Password" CssClass="form-control" placeholder="Confirm New Password"></asp:TextBox>
            </div>

            <asp:Button runat="server" ID="btnReset" Text="Update Password" CssClass="btn btn-success w-100" OnClick="btnReset_Click" />

            <div class="mt-3 text-center">
                <a href="Login.aspx">Back to Login</a>
            </div>
        </div>
    </form>
</body>
</html>
