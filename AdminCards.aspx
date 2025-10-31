<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminCards.aspx.cs" Inherits="WebSiteDesign.AdminCards" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Admin Panel | Manage Security Awareness</title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        body {
            background-color: #f8f9fa;
            font-family: 'Segoe UI', sans-serif;
        }

        .navbar {
            background-color: #212529;
        }

        .navbar-brand {
            color: #fff !important;
            font-weight: bold;
        }

        .card {
            border: none;
            border-radius: 10px;
            transition: all 0.3s ease;
        }

        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
        }

        .edit-btn {
            background-color: #ffc107;
            color: #000;
            border: none;
        }

        .delete-btn {
            background-color: #dc3545;
            color: #fff;
            border: none;
        }

        footer {
            background-color: #222;
            color: white;
            padding: 15px 0;
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">
        <!-- ✅ NAVBAR -->
        <nav class="navbar navbar-expand-lg p-3">
            <div class="container">
                <a class="navbar-brand" href="#">Admin Dashboard</a>
            </div>
        </nav>

        <!-- ✅ PAGE HEADER -->
        <div class="container text-center mt-4">
            <h2 class="fw-bold">Manage Security Awareness Articles</h2>
            <p class="text-muted">Review and update awareness topics</p>
        </div>

        <!-- ✅ REPEATER SECTION -->
        <section class="container py-4">
            <div class="row g-4">
                <asp:Repeater ID="rptAdminCards" runat="server" OnItemCommand="rptAdminCards_ItemCommand">
                    <ItemTemplate>
                        <div class="col-md-4">
                            <div class="card shadow-sm h-100">
                                <asp:Image ID="imgArticle" runat="server"
                                    ImageUrl='<%# ResolveUrl(Eval("ImagePath").ToString()) %>'
                                    CssClass="card-img-top" AlternateText='<%# Eval("Title") %>' />
                                <div class="card-body">
                                    <h5 class="card-title"><%# Eval("Title") %></h5>
                                    <p class="card-text text-muted">
                                        <%# Eval("Description").ToString().Length > 100
                                            ? Eval("Description").ToString().Substring(0, 100) + "..."
                                            : Eval("Description").ToString() %>
                                    </p>

                                    <div class="d-flex justify-content-between">
                                        <asp:Button ID="btnEdit" runat="server"
                                            Text="Edit"
                                            CommandName="EditCard"
                                            CommandArgument='<%# Eval("ID") %>'
                                            CssClass="btn btn-sm edit-btn" />

                                        <asp:Button ID="btnDelete" runat="server"
                                            Text="Delete"
                                            CommandName="DeleteCard"
                                            CommandArgument='<%# Eval("ID") %>'
                                            CssClass="btn btn-sm delete-btn" />
                                    </div>
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </section>

        <!-- ✅ FOOTER -->
        <footer class="text-center">
            <p>© 2025 ITCTRLS DIGISOL LLP. All rights reserved.</p>
        </footer>
    </form>
</body>
</html>
