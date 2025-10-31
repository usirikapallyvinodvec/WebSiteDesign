<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ErrorPage.aspx.cs" Inherits="WebSiteDesign.ErrorPage" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Error - Something Went Wrong</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <style>
        body { background-color: #f8f9fa; font-family: 'Segoe UI'; }
        .error-container {
            max-width: 600px;
            margin: 100px auto;
            background: white;
            border-radius: 15px;
            padding: 40px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.1);
            text-align: center;
        }
        h1 { color: #dc3545; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="error-container">
            <h1>⚠️ Oops! Something went wrong.</h1>
            <p class="lead text-muted">An unexpected error occurred while processing your request.</p>
            <asp:Label ID="lblErrorMessage" runat="server" CssClass="text-danger fw-bold"></asp:Label>
            <hr />
            <a href="Default.aspx" class="btn btn-primary">Go to Home</a>
        </div>
    </form>
</body>
</html>

