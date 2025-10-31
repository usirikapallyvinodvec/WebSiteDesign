<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="WebSiteDesign.Admin.Dashboard" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Manager Dashboard | ITCTRLS DIGISOL LLP</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: #f8f9fa;
        }
        .navbar {
            background-color: #007bff;
        }
        .navbar-brand, .nav-link {
            color: white !important;
        }
        .nav-link:hover {
            text-decoration: underline;
        }
        .dashboard-container {
            margin-top: 40px;
        }
        .card {
            border: none;
            border-radius: 12px;
            box-shadow: 0 3px 15px rgba(0,0,0,0.1);
            transition: transform 0.3s ease;
        }
        .card:hover {
            transform: translateY(-5px);
        }
        .card-body h5 {
            font-weight: 600;
        }
        footer {
            background-color: #222;
            color: white;
            padding: 10px;
            text-align: center;
            position: fixed;
            bottom: 0;
            left: 0;
            width: 100%;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
      
        <nav class="navbar navbar-expand-lg navbar-dark">
            <div class="container">
                <a class="navbar-brand" href="#">Manager Panel</a>
                <div class="collapse navbar-collapse">
                    <ul class="navbar-nav ms-auto">
                        <li class="nav-item">
                            <a class="nav-link" href="Dashboard.aspx">Dashboard</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="ContentApproval.aspx">Content Requests</a>
                        </li>
                        <li class="nav-item">
                            <asp:Button ID="btnLogout" runat="server" Text="Logout" CssClass="btn btn-danger btn-sm ms-2" OnClick="btnLogout_Click" />
                        </li>
                    </ul>
                </div>
            </div>
        </nav>

     
        <div class="container dashboard-container">
            <h2 class="text-center mb-4">Welcome, Manager 👋</h2>

            <div class="row g-4">
                <div class="col-md-4">
                    <div class="card text-center">
                        <div class="card-body">
                            <h5>📝 Review Content Changes</h5>
                            <p>Approve or reject website content updates requested by team members.</p>
                            <a href="ContentApproval.aspx" class="btn btn-primary">Manage Requests</a>
                        </div>
                    </div>
                </div>

                <div class="col-md-4">
                    <div class="card text-center">
                        <div class="card-body">
                            <h5>➕ Add New Articles</h5>
                            <p>Add new blog posts, pages, or information to the website.</p>
                            <a href="AddContent.aspx" class="btn btn-success">Add Content</a>
                        </div>
                    </div>
                </div>

                <div class="col-md-4">
                    <div class="card text-center">
                        <div class="card-body">
                            <h5>📊 System Logs</h5>
                            <p>View all manager actions and approved content logs.</p>
                            <a href="AdminLogs.aspx" class="btn btn-warning text-white">View Logs</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <footer>
            <p>© 2024 ITCTRLS DIGISOL LLP. All Rights Reserved.</p>
        </footer>
    </form>
</body>
</html>
creatin anthor one file 

using System;
using System.Configuration;

namespace Admin
{
    public partial class Dashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // ✅ Check if the admin is logged in
            if (!IsPostBack)
            {
                if (Session["AdminUsername"] == null)
                {
                    // Redirect to Login if no session found
                    Response.Redirect("Login.aspx");
                    return;
                }

                // ✅ Show welcome message dynamically
                string username = Session["AdminUsername"].ToString();
                Response.Write("<script>document.addEventListener('DOMContentLoaded', function() { document.querySelector('h2.text-center').innerHTML = 'Welcome, " + username + " 👋'; });</script>");
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            // ✅ Clear session and redirect to login page
            Session.Clear();
            Session.Abandon();
            Response.Redirect("Login.aspx");
        }
    }
}
