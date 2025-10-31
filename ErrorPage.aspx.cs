using System;

namespace WebSiteDesign
{
    public partial class ErrorPage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Request.QueryString["msg"] != null)
                lblErrorMessage.Text = Server.UrlDecode(Request.QueryString["msg"]);
            else
                lblErrorMessage.Text = "An unknown error occurred.";
        }
    }
}
