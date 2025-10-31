using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;

public partial class SecurityAwareness : System.Web.UI.Page
{
    private readonly string connStr = ConfigurationManager.ConnectionStrings["AdminDB"] != null
        ? ConfigurationManager.ConnectionStrings["AdminDB"].ConnectionString
        : string.Empty;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadDynamicContent();
        }
    }

    private void LoadDynamicContent()
    {
        DataTable dt = new DataTable();

        if (string.IsNullOrEmpty(connStr))
        {
            Response.Write("<div style='color:red; text-align:center; padding:10px;'>Error: connection string 'AdminDB' not found.</div>");
            return;
        }

        try
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                // load approved content from ContentRequests; RequestID used as ID
                string query = "SELECT RequestID AS ID, PageName, Title, Description, ImagePath FROM ContentRequests WHERE Status = 'Approved' ORDER BY RequestDate DESC";

                using (SqlDataAdapter da = new SqlDataAdapter(query, conn))
                {
                    da.Fill(dt);
                }
            }

            // If no DB rows, use three default cards
            if (dt.Rows.Count == 0)
            {
                dt = GetDefaultCards();
            }
            else
            {
                // Normalize ImagePath values: ensure starts with ~/ or / ; set default if null/empty
                foreach (DataRow row in dt.Rows)
                {
                    object imgObj = row["ImagePath"];
                    string img = imgObj == DBNull.Value ? string.Empty : imgObj.ToString().Trim();

                    if (string.IsNullOrEmpty(img))
                    {
                        row["ImagePath"] = "~/Images/default-article.jpg";
                    }
                    else
                    {
                        if (!img.StartsWith("~/", StringComparison.OrdinalIgnoreCase) && !img.StartsWith("/", StringComparison.OrdinalIgnoreCase))
                        {
                            row["ImagePath"] = "~/" + img.TrimStart('~', '/');
                        }
                    }
                }
            }

            rptContent.DataSource = dt;
            rptContent.DataBind();
        }
        catch (Exception ex)
        {
            string safe = ex.Message.Replace("'", "\\'");
            ClientScript.RegisterStartupScript(this.GetType(), "err", "alert('Error loading content: " + safe + "');", true);
        }
    }

    private DataTable GetDefaultCards()
    {
        DataTable dt = new DataTable();
        dt.Columns.Add("ID", typeof(int));
        dt.Columns.Add("PageName", typeof(string));
        dt.Columns.Add("Title", typeof(string));
        dt.Columns.Add("Description", typeof(string));
        dt.Columns.Add("ImagePath", typeof(string));

        // 1 -> RansomwareDetails.aspx
        dt.Rows.Add(1, "RansomwareDetails", "Understanding Ransomware Attacks",
            "Learn how ransomware spreads and ways to defend against it.",
            "~/Images/ransomware.jpg");

        // 2 -> PhishingDetails.aspx
        dt.Rows.Add(2, "PhishingDetails", "How to Spot Phishing Emails",
            "Recognize and avoid fake emails designed to steal your credentials.",
            "~/Images/phishing.jpg");

        // 3 -> DangerousPasswordDetails.aspx
        dt.Rows.Add(3, "DangerousPasswordDetails", "Creating Strong Passwords",
            "Tips for generating strong, secure passwords that protect your accounts.",
            "~/Images/passwords.jpg");

        return dt;
    }

    // handle LinkButton clicks inside Repeater
    protected void rptContent_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        if (e.CommandName == "ReadMore")
        {
            string pageName = (e.CommandArgument ?? string.Empty).ToString().Trim();

            if (string.IsNullOrEmpty(pageName))
            {
                // safeguard: do nothing
                return;
            }

            // Map known page names to their .aspx files (ensures correct redirection)
            string target = "";

            if (string.Equals(pageName, "RansomwareDetails", StringComparison.OrdinalIgnoreCase))
            {
                target = "~/RansomwareDetails.aspx";
            }
            else if (string.Equals(pageName, "PhishingDetails", StringComparison.OrdinalIgnoreCase))
            {
                target = "~/PhishingDetails.aspx";
            }
            else if (string.Equals(pageName, "DangerousPasswordDetails", StringComparison.OrdinalIgnoreCase) ||
                     string.Equals(pageName, "DangerousPassword", StringComparison.OrdinalIgnoreCase))
            {
                target = "~/DangerousPasswordDetails.aspx";
            }
            else
            {
                // fallback: try direct .aspx under root
                target = "~/" + pageName + ".aspx";
            }

            // Redirect safely
            try
            {
                Response.Redirect(ResolveUrl(target), false);
                Context.ApplicationInstance.CompleteRequest();
            }
            catch (Exception)
            {
                // If redirect fails, show message instead of throwing
                ClientScript.RegisterStartupScript(this.GetType(), "redirErr",
                    "alert('Page not found: " + pageName.Replace("'", "") + "');", true);
            }
        }
        else if (e.CommandName == "EditCard")
        {
            // Admin edit action: go to EditCard.aspx with ID (adjust as your route)
            string id = e.CommandArgument.ToString();
            Response.Redirect(ResolveUrl("~/Admin/EditCard.aspx?ID=" + id), false);
            Context.ApplicationInstance.CompleteRequest();
        }
    }
}
