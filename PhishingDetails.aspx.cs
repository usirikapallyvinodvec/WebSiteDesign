using System;
using System.Web.UI;

namespace WebSiteDesign
{
    public partial class PhishingDetails : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // ✅ Set the article image
                imgPhishing.ImageUrl = "~/Images/phishing-attack.jpg";
            }
        }
    }
}
