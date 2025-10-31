<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminRegister.aspx.cs" Inherits="WebSiteDesign.Admin.AdminRegister" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Admin Registration | ITCTRLS DIGISOL LLP</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server" class="container mt-5">
        <div class="card p-4 shadow w-50 mx-auto">
            <h3 class="text-center text-primary mb-3">Admin Registration</h3>

            <asp:Label runat="server" ID="lblMsg" CssClass="text-danger"></asp:Label>

            <div class="mb-3">
                <asp:TextBox runat="server" ID="txtFullName" CssClass="form-control" placeholder="Full Name"></asp:TextBox>
            </div>
            <div class="mb-3">
                <asp:TextBox runat="server" ID="txtEmail" CssClass="form-control" placeholder="Email"></asp:TextBox>
            </div>
            <div class="mb-3">
                <asp:TextBox runat="server" ID="txtUsername" CssClass="form-control" placeholder="Username"></asp:TextBox>
            </div>
            <div class="mb-3">
                <asp:TextBox runat="server" ID="txtPassword" TextMode="Password" CssClass="form-control" placeholder="Password"></asp:TextBox>
            </div>
            <div class="mb-3">
                <asp:TextBox runat="server" ID="txtConfirmPassword" TextMode="Password" CssClass="form-control" placeholder="Confirm Password"></asp:TextBox>
            </div>

            <asp:Button runat="server" ID="btnRegister" Text="Register" CssClass="btn btn-primary w-100" OnClick="btnRegister_Click" />
            <div class="mt-3 text-center">
                <a href="Login.aspx">Already have an account? Login</a>
            </div>
        </div>
    </form>
</body>
</html>
