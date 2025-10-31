

<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminLogs.aspx.cs" Inherits="WebSiteDesign.Admin.AdminLogs" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Admin Logs | ITCTRLS DIGISOL LLP</title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        body {
            background-color: #f8f9fa;
            font-family: 'Segoe UI', sans-serif;
        }
        .header {
            background: linear-gradient(90deg, #0d6efd, #6f42c1);
            color: white;
            padding: 40px 0;
            text-align: center;
            margin-bottom: 40px;
        }
        .header h2 {
            font-weight: bold;
        }
        .card {
            border: none;
            border-radius: 15px;
            box-shadow: 0 3px 10px rgba(0, 0, 0, 0.1);
            transition: transform 0.2s ease-in-out;
        }
        .card:hover {
            transform: translateY(-5px);
        }
        .card img {
            border-top-left-radius: 15px;
            border-top-right-radius: 15px;
            height: 200px;
            object-fit: cover;
        }
        .btn-refresh {
            background-color: #ffc107;
            color: white;
            border: none;
            transition: 0.3s;
        }
        .btn-refresh:hover {
            background-color: #e0a800;
        }
        footer {
            margin-top: 40px;
            background-color: #212529;
            color: #fff;
            text-align: center;
            padding: 15px;
        }
    </style>
</head>

<body>
<form id="form1" runat="server">
    <!-- Header -->
    <div class="header">
        <h2>🧾 Admin Activity Logs</h2>
        <p class="lead">Track all actions performed by administrators.</p>
    </div>

    <!-- Logs Section -->
    <div class="container mb-5">
        <div class="d-flex justify-content-end mb-4">
            <asp:Button ID="btnRefresh" runat="server" Text="🔄 Refresh Logs" CssClass="btn btn-refresh px-4" OnClick="btnRefresh_Click" />
        </div>

        <div class="row g-4">
            <asp:Repeater ID="rptLogs" runat="server">
                <ItemTemplate>
                    <div class="col-md-4">
                        <div class="card h-100">
                            <img src='<%# string.IsNullOrEmpty(Eval("ImagePath").ToString()) 
                                ? ResolveUrl("~/Images/default-article.jpg") 
                                : ResolveUrl(Eval("ImagePath").ToString()) %>'
                                alt="Log Image" class="card-img-top" />
                            <div class="card-body">
                                <h5 class="fw-bold text-dark mb-2"><%# Eval("Title") %></h5>
                                <p class="text-muted small"><%# Eval("Description") %></p>
                                <hr />
                                <p class="mb-0 small text-secondary">
                                    <b>Action:</b> <%# Eval("ActionType") %><br />
                                    <b>By:</b> <%# Eval("ActionTakenBy") %><br />
                                    <b>Date:</b> <%# String.Format("{0:dd-MMM-yyyy hh:mm tt}", Eval("ActionDate")) %>
                                </p>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>

        <asp:Label ID="lblNoLogs" runat="server" Text="No activity logs found." 
                   CssClass="text-center d-block mt-4 text-muted fw-bold" Visible="false"></asp:Label>
    </div>

    <footer>
        <p>© <%= DateTime.Now.Year %> ITCTRLS DIGISOL LLP. All Rights Reserved.</p>
    </footer>
</form>
</body>
</html>

