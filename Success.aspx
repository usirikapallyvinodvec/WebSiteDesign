
<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Success.aspx.cs" Inherits="WebSiteDesign.Success" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Success - Operation Completed</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="container text-center mt-5">
            <div class="alert alert-success">
                ✅ Your action was completed successfully!
            </div>
            <a href="Default.aspx" class="btn btn-primary">Go Home</a>
        </div>
    </form>
</body>
</html>
