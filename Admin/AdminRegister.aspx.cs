using System;
using System.Configuration;
using System.Data.SqlClient;

namespace WebSiteDesign.Admin
{
    public partial class AdminRegister : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["AdminDB"].ConnectionString;

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            string name = txtFullName.Text.Trim();
            string email = txtEmail.Text.Trim();
            string username = txtUsername.Text.Trim();
            string password = txtPassword.Text.Trim();
            string confirm = txtConfirmPassword.Text.Trim();

            if (string.IsNullOrEmpty(name) || string.IsNullOrEmpty(email) ||
                string.IsNullOrEmpty(username) || string.IsNullOrEmpty(password))
            {
                lblMsg.Text = "⚠️ All fields are required.";
                return;
            }

            if (password != confirm)
            {
                lblMsg.Text = "❌ Passwords do not match.";
                return;
            }

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();

                // Check if username exists
                string checkUser = "SELECT COUNT(*) FROM AdminUsers WHERE Username=@Username";
                SqlCommand checkCmd = new SqlCommand(checkUser, conn);
                checkCmd.Parameters.AddWithValue("@Username", username);

                int exists = Convert.ToInt32(checkCmd.ExecuteScalar());
                if (exists > 0)
                {
                    lblMsg.Text = "⚠️ Username already exists. Choose another.";
                    return;
                }

                // Insert new admin
                string query = "INSERT INTO AdminUsers (FullName, Email, Username, Password) VALUES (@FullName, @Email, @Username, @Password)";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@FullName", name);
                cmd.Parameters.AddWithValue("@Email", email);
                cmd.Parameters.AddWithValue("@Username", username);
                cmd.Parameters.AddWithValue("@Password", password);

                cmd.ExecuteNonQuery();

                lblMsg.Text = "✅ Registration successful! Redirecting to login...";
                Response.AddHeader("REFRESH", "2;URL=Login.aspx");
            }
        }
    }
}
