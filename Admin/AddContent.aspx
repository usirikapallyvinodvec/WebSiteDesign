<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AddContent.aspx.cs" Inherits="WebSiteDesign.Admin.AddContent" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Add Security Awareness Content</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <style>
        body { background: #f8f9fa; font-family: 'Segoe UI'; }
        .card { margin-top: 40px; border-radius: 10px; }
        .form-label { font-weight: 600; }
    </style>
</head>
<body>
    <form id="form1" runat="server" class="container">
        <div class="card shadow p-4">
            <h3 class="text-center mb-4 fw-bold">➕ Add New Security Awareness Content</h3>

            <div class="mb-3">
                <label class="form-label">Page Name (e.g. RansomwareDetails)</label>
                <asp:TextBox ID="txtPageName" runat="server" CssClass="form-control" placeholder="Enter Page Name"></asp:TextBox>
            </div>

            <div class="mb-3">
                <label class="form-label">Title</label>
                <asp:TextBox ID="txtTitle" runat="server" CssClass="form-control" placeholder="Enter Title"></asp:TextBox>
            </div>

            <div class="mb-3">
                <label class="form-label">Description</label>
                <asp:TextBox ID="txtDescription" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="4" placeholder="Enter Description"></asp:TextBox>
            </div>

            <div class="mb-3">
                <label class="form-label">Image Path</label>
                <asp:TextBox ID="txtImagePath" runat="server" CssClass="form-control" placeholder="~/Images/filename.jpg"></asp:TextBox>
            </div>

            <asp:Button ID="btnSubmit" runat="server" Text="Submit" CssClass="btn btn-primary w-100" OnClick="btnSubmit_Click" />

            <asp:Label ID="lblMessage" runat="server" CssClass="d-block text-center mt-3 fw-bold"></asp:Label>
        </div>
    </form>
</body>
</html>
