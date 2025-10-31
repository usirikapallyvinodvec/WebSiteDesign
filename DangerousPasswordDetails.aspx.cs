using System;

namespace WebSiteDesign
{
    public partial class DangerousPasswordDetails : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // ✅ Ensure controls are initialized properly
                imgArticle.ImageUrl = ResolveUrl("~/Images/malware.jpg");

                // ✅ Only call this after adding runat="server" to the section
                bannerSection.Visible = true;
            }
        }
    }
}
