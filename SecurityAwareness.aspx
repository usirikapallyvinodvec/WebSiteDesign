<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SecurityAwareness.aspx.cs" Inherits="SecurityAwareness" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Cyber Security Awareness | ITCTRLS</title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        body { font-family: 'Segoe UI', sans-serif; }
        .hero-section { position: relative; height: 400px; color: #fff; text-shadow: 0 2px 5px rgba(0,0,0,0.7);
                       background: url('<%= ResolveUrl("~/Images/security-banner.png") %>') center/cover no-repeat; }
        .card { border: none; border-radius: 15px; overflow: hidden; transition: all 0.3s ease; }
        .card:hover { transform: translateY(-10px); box-shadow: 0 10px 25px rgba(0,0,0,0.15); }
        .card-img-top { height: 200px; object-fit: cover; }
        .edit-btn { background-color: #ffc107; border: none; color: #000; font-weight: 500; }
        footer { background-color: #222; color: #fff; padding: 20px 0; }
    </style>
</head>

<body>
    <form id="form1" runat="server">
        <header class="navbar navbar-expand-lg navbar-dark bg-dark p-3">
            <div class="container">
                <a class="navbar-brand fw-bold text-white" href="Default.aspx">ITCTRLS DIGISOL LLP</a>
            </div>
        </header>

        <section class="hero-section d-flex align-items-center justify-content-center text-center">
            <div>
                <h1 class="fw-bold">Cyber Security Awareness</h1>
                <p>Protect yourself and your organization from digital threats</p>
            </div>
        </section>

        <section class="container py-5">
            <h2 class="text-center fw-bold mb-4">Latest Security Awareness Topics</h2>
            <div class="row g-4">
                <asp:Repeater ID="rptContent" runat="server" OnItemCommand="rptContent_ItemCommand">
                    <ItemTemplate>
                        <div class="col-md-4">
                            <div class="card shadow-sm h-100">
                                <asp:Image 
                                    ID="imgArticle" 
                                    runat="server"
                                    ImageUrl='<%# ResolveUrl(Eval("ImagePath").ToString()) %>'
                                    CssClass="card-img-top"
                                    AlternateText='<%# Eval("Title") %>'
                                    onerror="this.src='Images/default-article.jpg';" />

                                <div class="card-body">
                                    <h5 class="card-title fw-bold"><%# Eval("Title") %></h5>
                                    <p class="card-text text-muted">
                                        <%# (Eval("Description") != null && Eval("Description").ToString().Length > 120)
                                            ? Eval("Description").ToString().Substring(0, 120) + "..."
                                            : Eval("Description") %>
                                    </p>

                                    <!-- LinkButton triggers server ItemCommand to redirect reliably -->
                                    <asp:LinkButton ID="btnReadMore" runat="server"
                                        Text="Read More"
                                        CommandName="ReadMore"
                                        CommandArgument='<%# Eval("PageName") %>'
                                        CssClass="btn btn-primary btn-sm" />

                                    <!-- Admin edit button (visible only when Session["IsAdmin"] is true) -->
                                    <asp:Button ID="btnEdit" runat="server"
                                        Text="Edit"
                                        CommandName="EditCard"
                                        CommandArgument='<%# Eval("ID") %>'
                                        CssClass="btn btn-sm edit-btn ms-2"
                                        Visible='<%# (Session["IsAdmin"] != null && Convert.ToBoolean(Session["IsAdmin"])) %>' />
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </section>

        <footer class="text-center">
            <p>© 2025 ITCTRLS DIGISOL LLP. All rights reserved.</p>
        </footer>
    </form>
</body>
</html>
