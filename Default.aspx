<%@ Page Title="Home | WebSiteDesign" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    CodeFile="Default.aspx.cs" Inherits="WebSiteDesign._Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <!-- ✅ HERO SECTION -->
    <section class="text-center py-5 bg-light border rounded shadow-sm mt-3">
        <div class="container">
            <h1 class="fw-bold mb-3 text-dark display-5">Welcome to WebSiteDesign</h1>
            <p class="lead mb-4 text-secondary">
                Empowering organizations through awareness, innovation, and secure web design.
            </p>
            <a href="SecurityAwareness.aspx" class="btn btn-primary btn-lg px-4 shadow-sm">
                Explore Security Awareness
            </a>
        </div>
    </section>

    <!-- ✅ FEATURE CARDS -->
    <section class="container py-5">
        <div class="row g-4">

            <!-- Cyber Awareness -->
            <div class="col-md-4">
                <div class="card border-0 shadow-sm h-100 text-center hover-shadow transition">
                    <div class="card-body p-4">
                        <asp:Image ID="imgAwareness" runat="server"
                            ImageUrl="~/Images/security-banner.png"
                            CssClass="img-fluid mb-3 rounded" AlternateText="Cyber Awareness" />
                        <h5 class="card-title fw-bold text-dark">Cyber Awareness</h5>
                        <p class="card-text text-secondary">
                            Stay updated with best practices and current cybersecurity trends to safeguard your data.
                        </p>
                        <a href="SecurityAwareness.aspx" class="btn btn-outline-primary btn-sm">
                            Read More
                        </a>
                    </div>
                </div>
            </div>

            <!-- Modern Web Design -->
            <div class="col-md-4">
                <div class="card border-0 shadow-sm h-100 text-center hover-shadow transition">
                    <div class="card-body p-4">
                        <asp:Image ID="imgDesign" runat="server"
                            ImageUrl="~/Images/default-article.jpg"
                            CssClass="img-fluid mb-3 rounded" AlternateText="Modern Web Design" />
                        <h5 class="card-title fw-bold text-dark">Modern Web Design</h5>
                        <p class="card-text text-secondary">
                            Build professional, responsive, and secure websites using the latest web technologies.
                        </p>
                        <a href="About.aspx" class="btn btn-outline-primary btn-sm">
                            Learn More
                        </a>
                    </div>
                </div>
            </div>

            <!-- Technical Support -->
            <div class="col-md-4">
                <div class="card border-0 shadow-sm h-100 text-center hover-shadow transition">
                    <div class="card-body p-4">
                        <asp:Image ID="imgSupport" runat="server"
                            ImageUrl="~/Images/support.jpg"
                            CssClass="img-fluid mb-3 rounded" AlternateText="Technical Support" />
                        <h5 class="card-title fw-bold text-dark">Technical Support</h5>
                        <p class="card-text text-secondary">
                            Get help from our experienced team to resolve web issues and improve security posture.
                        </p>
                        <a href="Contact.aspx" class="btn btn-outline-primary btn-sm">
                            Contact Us
                        </a>
                    </div>
                </div>
            </div>

        </div>
    </section>

</asp:Content>
