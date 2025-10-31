using System;

namespace WebSiteDesign.Admin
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
                Response.Write("<script>document.addEventListener('DOMContentLoaded', function() { document.querySelector('h2.text-center').innerHTML = '------Welcome DashBoard-------👋'; });</script>");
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
