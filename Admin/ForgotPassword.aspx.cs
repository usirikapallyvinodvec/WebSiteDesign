using System;
using System.Configuration;
using System.Data.SqlClient;

namespace WebSiteDesign.Admin
{
    public partial class ForgotPassword : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["AdminDB"].ConnectionString;

        protected void btnReset_Click(object sender, EventArgs e)
        {
            string username = txtUsername.Text.Trim();
            string newPass = txtNewPassword.Text.Trim();
            string confirm = txtConfirmPassword.Text.Trim();

            if (string.IsNullOrEmpty(username) || string.IsNullOrEmpty(newPass))
            {
                lblMsg.Text = "⚠️ All fields are required.";
                return;
            }

            if (newPass != confirm)
            {
                lblMsg.Text = "❌ Passwords do not match.";
                return;
            }

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();

                string checkUser = "SELECT COUNT(*) FROM AdminUsers WHERE Username=@Username";
                SqlCommand checkCmd = new SqlCommand(checkUser, conn);
                checkCmd.Parameters.AddWithValue("@Username", username);

                int exists = Convert.ToInt32(checkCmd.ExecuteScalar());
                if (exists == 0)
                {
                    lblMsg.Text = "❌ Username not found.";
                    return;
                }

                string updateQuery = "UPDATE AdminUsers SET Password=@Password WHERE Username=@Username";
                SqlCommand cmd = new SqlCommand(updateQuery, conn);
                cmd.Parameters.AddWithValue("@Username", username);
                cmd.Parameters.AddWithValue("@Password", newPass);
                cmd.ExecuteNonQuery();

                lblMsg.Text = "✅ Password updated successfully! Redirecting to login...";
                Response.AddHeader("REFRESH", "2;URL=Login.aspx");
            }
        }
    }
}
