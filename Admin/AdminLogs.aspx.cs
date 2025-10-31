using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace WebSiteDesign.Admin
{
    public partial class AdminLogs : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["AdminDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadLogs();
            }
        }

        protected void btnRefresh_Click(object sender, EventArgs e)
        {
            LoadLogs();
        }

        private void LoadLogs()
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = @"
                        SELECT TOP 20 
                            Title, 
                            Description, 
                            ActionType, 
                            ActionTakenBy, 
                            ActionDate, 
                            ImagePath
                        FROM AdminLogs
                        ORDER BY ActionDate DESC";

                    SqlDataAdapter da = new SqlDataAdapter(query, conn);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    if (dt.Rows.Count > 0)
                    {
                        rptLogs.DataSource = dt;
                        rptLogs.DataBind();
                        lblNoLogs.Visible = false;
                    }
                    else
                    {
                        rptLogs.DataSource = null;
                        rptLogs.DataBind();
                        lblNoLogs.Visible = true;
                    }
                }
            }
            catch (Exception ex)
            {
                lblNoLogs.Text = "⚠️ Error loading logs: " + ex.Message;
                lblNoLogs.Visible = true;
            }
        }
    }
}
