<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SecurityAwareness.aspx.cs" Inherits="SecurityAwareness" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Cyber Security Awareness | ITCTRLS</title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        .hero-section {
            position: relative;
            height: 450px;
            color: #fff;
            text-shadow: 0 2px 5px rgba(0, 0, 0, 0.7);
            background: url('<%= ResolveUrl("~/Images/security-banner.png") %>') center/cover no-repeat;
        }

        .card {
            border: none;
            border-radius: 15px;
            overflow: hidden;
            transition: all 0.4s ease;
        }

        .card:hover {
            transform: translateY(-10px);
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.15);
        }

        .card-img-top {
            height: 220px;
            object-fit: cover;
        }

        footer {
            background-color: #222;
            color: #fff;
            padding: 20px 0;
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        <!-- ✅ NAVBAR -->
        <header class="navbar navbar-expand-lg navbar-dark bg-dark p-3">
            <div class="container">
                <a class="navbar-brand fw-bold text-white" href="#">ITCTRLS DIGISOL LLP</a>
            </div>
        </header>

        <!-- ✅ HERO -->
        <section class="hero-section d-flex align-items-center justify-content-center text-center">
            <div>
                <h1 class="fw-bold">Cyber Security Awareness</h1>
                <p>Protect yourself and your organization from digital threats</p>
            </div>
        </section>

        <!-- ✅ DYNAMIC CONTENT -->
        <section class="container py-5">
            <h2 class="text-center fw-bold mb-4">Latest Security Awareness Topics</h2>
            <div class="row g-4">
                <asp:Repeater ID="rptContent" runat="server">
                    <ItemTemplate>
                        <div class="col-md-4">
                            <div class="card shadow-sm h-100">
                                <asp:Image ID="imgArticle" runat="server"
                                    ImageUrl='<%# string.IsNullOrEmpty(Eval("ImagePath") as string)
                                        ? ResolveUrl("~/Images/default-article.jpg")
                                        : ResolveUrl(Eval("ImagePath").ToString()) %>'
                                    CssClass="card-img-top"
                                    AlternateText='<%# Eval("Title") %>' />

                                <div class="card-body">
                                    <h5 class="card-title"><%# Eval("Title") %></h5>
                                    <p class="card-text">
                                        <%# (Eval("Description") != null && Eval("Description").ToString().Length > 120)
                                            ? Eval("Description").ToString().Substring(0, 120) + "..."
                                            : Eval("Description") %>
                                    </p>
                                    <a href='<%# Eval("PageName") + ".aspx" %>' class="btn btn-primary btn-sm">
                                        Learn More
                                    </a>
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

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
