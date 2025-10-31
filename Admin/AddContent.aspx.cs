using System;
using System.Configuration;
using System.Data.SqlClient;

namespace WebSiteDesign.Admin
{
    public partial class AddContent : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["AdminDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            lblMessage.Text = "";
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            try
            {
                if (string.IsNullOrWhiteSpace(txtPageName.Text) ||
                    string.IsNullOrWhiteSpace(txtTitle.Text) ||
                    string.IsNullOrWhiteSpace(txtDescription.Text))
                {
                    lblMessage.Text = "⚠️ Please fill in all required fields.";
                    lblMessage.CssClass = "text-danger fw-bold text-center";
                    return;
                }

                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = @"INSERT INTO ContentRequests 
                                    (PageName, Title, Description, ImagePath, RequestedBy, Status)
                                    VALUES (@PageName, @Title, @Description, @ImagePath, @RequestedBy, 'Pending')";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@PageName", txtPageName.Text.Trim());
                    cmd.Parameters.AddWithValue("@Title", txtTitle.Text.Trim());
                    cmd.Parameters.AddWithValue("@Description", txtDescription.Text.Trim());
                    cmd.Parameters.AddWithValue("@ImagePath", string.IsNullOrEmpty(txtImagePath.Text)
                                                        ? (object)DBNull.Value
                                                        : txtImagePath.Text.Trim());
                    cmd.Parameters.AddWithValue("@RequestedBy", Session["AdminUsername"] ?? "Admin");

                    conn.Open();
                    cmd.ExecuteNonQuery();
                }

                // ✅ Success message — no redirect to error page
                lblMessage.Text = "✅ Data submitted successfully! Awaiting admin approval.";
                lblMessage.CssClass = "text-success fw-bold text-center";

                // ✅ Redirect to Admin Approval page after short delay
                Response.AddHeader("REFRESH", "2;URL=ContentApproval.aspx");
            }
            catch (Exception ex)
            {
                // ✅ If any runtime error, redirect to ErrorPage
                Session["ErrorMessage"] = ex.Message;
                Response.Redirect("~/ErrorPage.aspx");
            }
        }
    }
}
