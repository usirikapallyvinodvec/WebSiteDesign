using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace WebSiteDesign.Admin
{
    public partial class AdminActivityLogs : System.Web.UI.Page
    {
        private readonly string connStr = ConfigurationManager.ConnectionStrings["AdminDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                LoadLogs();
        }

        // ✅ Load logs or filter by keyword
        private void LoadLogs(string filter = "")
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                using (SqlCommand cmd = new SqlCommand(@"
                    SELECT LogID, AdminUsername, ActionType, ActionDescription, ActionDate
                    FROM AdminActivityLogs
                    WHERE 
                        (@filter = '' 
                        OR AdminUsername LIKE '%' + @filter + '%' 
                        OR ActionType LIKE '%' + @filter + '%' 
                        OR ActionDescription LIKE '%' + @filter + '%')
                    ORDER BY ActionDate DESC", conn))
                {
                    cmd.Parameters.AddWithValue("@filter", filter);

                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    gvLogs.DataSource = dt;
                    gvLogs.DataBind();
                }
            }
            catch (SqlException sqlEx)
            {
                ShowAlert("Database error: " + sqlEx.Message);
            }
            catch (Exception ex)
            {
                ShowAlert("Unexpected error: " + ex.Message);
            }
        }

        // ✅ Search button click
        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadLogs(txtSearch.Text.Trim());
        }

        // ✅ Paging
        protected void gvLogs_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvLogs.PageIndex = e.NewPageIndex;
            LoadLogs(txtSearch.Text.Trim());
        }

        // ✅ Helper: Show clean alert
        private void ShowAlert(string message)
        {
            string script = $"alert('{message.Replace("'", "").Replace(Environment.NewLine, " ")}');";
            ClientScript.RegisterStartupScript(this.GetType(), "alert", script, true);
        }
    }
}
