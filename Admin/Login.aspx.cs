using System;
using System.Configuration;
using System.Data.SqlClient;

namespace WebSiteDesign.Admin
{
    public partial class Login : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["AdminDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Session.Clear();
                lblMessage.Text = "";
                GenerateCaptcha();
            }
        }

        private void GenerateCaptcha()
        {
            string captcha = Guid.NewGuid().ToString().Substring(0, 6).ToUpper();
            Session["Captcha"] = captcha;
            imgCaptcha.ImageUrl = "~/Admin/CaptchaHandler.ashx?x=" + DateTime.Now.Ticks;
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string username = txtUsername.Text.Trim();
            string password = txtPassword.Text.Trim();
            string enteredCaptcha = txtCaptcha.Text.Trim();
            string actualCaptcha = Session["Captcha"]?.ToString();

            lblMessage.Text = "";

            if (string.IsNullOrEmpty(username) || string.IsNullOrEmpty(password))
            {
                lblMessage.Text = "⚠️ Please enter both Username and Password.";
                return;
            }

            if (string.IsNullOrEmpty(enteredCaptcha))
            {
                lblMessage.Text = "⚠️ Please enter the CAPTCHA.";
                return;
            }

            if (enteredCaptcha != actualCaptcha)
            {
                lblMessage.Text = "❌ Invalid CAPTCHA. Please try again.";
                GenerateCaptcha();
                return;
            }

            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();

                    string query = "SELECT COUNT(*) FROM AdminUsers WHERE Username=@Username AND Password=@Password";
                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@Username", username);
                    cmd.Parameters.AddWithValue("@Password", password);

                    int count = Convert.ToInt32(cmd.ExecuteScalar());

                    if (count == 1)
                    {
                        Session["AdminUsername"] = username;
                        Response.Redirect("Dashboard.html");
                    }
                    else
                    {
                        lblMessage.Text = "❌ Invalid Username or Password.";
                        GenerateCaptcha();
                    }
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = "⚠️ Error: " + ex.Message;
            }
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            // Redirect to registration page directly (no validation required)
            Response.Redirect("AdminRegister.aspx");
        }
    }
}
