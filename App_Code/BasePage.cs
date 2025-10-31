using System;
using System.Web;
using System.Web.UI;
using System.Configuration;
using System.Data.SqlClient;

namespace WebSiteDesign
{
    public class BasePage : Page
    {
        private readonly string connStr = ConfigurationManager.ConnectionStrings["AdminDB"].ConnectionString;

        protected override void OnInit(EventArgs e)
        {
            base.OnInit(e);

            // ✅ Ensure user session exists (for admin pages)
            if (Request.Url.AbsolutePath.ToLower().Contains("/admin/"))
            {
                if (Session["AdminUsername"] == null)
                {
                    Response.Redirect("~/Admin/Login.aspx");
                }
            }
        }

        protected override void OnError(EventArgs e)
        {
            Exception ex = Server.GetLastError();
            LogError(ex);
            base.OnError(e);
        }

        // ✅ Log any unhandled errors to AdminActivityLogs table
        private void LogError(Exception ex)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = @"INSERT INTO AdminActivityLogs 
                                     (AdminUsername, ActionType, ActionDescription, ActionDate)
                                     VALUES (@AdminUsername, @ActionType, @ActionDescription, @ActionDate)";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@AdminUsername", Session["AdminUsername"] ?? "System");
                    cmd.Parameters.AddWithValue("@ActionType", "Error");
                    cmd.Parameters.AddWithValue("@ActionDescription", ex.Message);
                    cmd.Parameters.AddWithValue("@ActionDate", DateTime.Now);

                    conn.Open();
                    cmd.ExecuteNonQuery();
                }
            }
            catch
            {
                // Ignore logging errors
            }
        }

        // ✅ Optional: Helper method to log admin actions
        protected void LogAction(string actionType, string description)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = @"INSERT INTO AdminActivityLogs 
                                     (AdminUsername, ActionType, ActionDescription, ActionDate)
                                     VALUES (@AdminUsername, @ActionType, @ActionDescription, @ActionDate)";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@AdminUsername", Session["AdminUsername"] ?? "System");
                    cmd.Parameters.AddWithValue("@ActionType", actionType);
                    cmd.Parameters.AddWithValue("@ActionDescription", description);
                    cmd.Parameters.AddWithValue("@ActionDate", DateTime.Now);

                    conn.Open();
                    cmd.ExecuteNonQuery();
                }
            }
            catch
            {
                // Silent fail — don't crash the page for log errors
            }
        }
    }
}
