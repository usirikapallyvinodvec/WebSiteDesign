using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace WebSiteDesign.Admin
{
    public partial class ContentApproval : System.Web.UI.Page
    {
        private readonly string connStr = ConfigurationManager.ConnectionStrings["AdminDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                LoadPendingRequests();
        }

        protected void btnRefresh_Click(object sender, EventArgs e)
        {
            LoadPendingRequests();
        }

        private void LoadPendingRequests()
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = @"
                        SELECT RequestID, PageName, Title, Description, RequestedBy, RequestDate, Status
                        FROM ContentRequests
                        WHERE Status = 'Pending'
                        ORDER BY RequestDate DESC";

                    SqlDataAdapter da = new SqlDataAdapter(query, conn);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    gvRequests.DataSource = dt;
                    gvRequests.DataBind();

                    lblMessage.Text = dt.Rows.Count == 0 ? "✅ No pending requests." : "";
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = "⚠️ Error loading data: " + ex.Message;
            }
        }

        protected void gvRequests_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Approve" || e.CommandName == "Reject")
            {
                int requestId = Convert.ToInt32(e.CommandArgument);
                string newStatus = e.CommandName == "Approve" ? "Approved" : "Rejected";
                string admin = Session["AdminUsername"] != null ? Session["AdminUsername"].ToString() : "System";

                try
                {
                    using (SqlConnection conn = new SqlConnection(connStr))
                    {
                        conn.Open();

                        // ✅ Fetch current request details
                        string fetchQuery = "SELECT Title, Description, ImagePath FROM ContentRequests WHERE RequestID = @RequestID";
                        SqlCommand fetchCmd = new SqlCommand(fetchQuery, conn);
                        fetchCmd.Parameters.AddWithValue("@RequestID", requestId);

                        string title = "", desc = "", imagePath = null;
                        SqlDataReader dr = fetchCmd.ExecuteReader();
                        if (dr.Read())
                        {
                            title = dr["Title"].ToString();
                            desc = dr["Description"].ToString();
                            imagePath = dr["ImagePath"] == DBNull.Value ? null : dr["ImagePath"].ToString();
                        }
                        dr.Close();

                        // ✅ Update ContentRequests status
                        string updateQuery = "UPDATE ContentRequests SET Status=@Status WHERE RequestID=@RequestID";
                        SqlCommand updateCmd = new SqlCommand(updateQuery, conn);
                        updateCmd.Parameters.AddWithValue("@Status", newStatus);
                        updateCmd.Parameters.AddWithValue("@RequestID", requestId);
                        updateCmd.ExecuteNonQuery();

                        if (newStatus == "Approved")
                        {
                            string insertQuery = @"
                                INSERT INTO SecurityAwareness (PageName, Title, Description, ImagePath, CreatedDate)
                                SELECT PageName, Title, Description, 
                                       ISNULL(ImagePath, '~/Images/default-article.jpg'), 
                                       GETDATE()
                                FROM ContentRequests WHERE RequestID = @RequestID";

                            SqlCommand insertCmd = new SqlCommand(insertQuery, conn);
                            insertCmd.Parameters.AddWithValue("@RequestID", requestId);
                            insertCmd.ExecuteNonQuery();
                        }



                        // ✅ Log the action
                        LogAdminAction(title, desc, newStatus, admin, imagePath);
                    }

                    LoadPendingRequests();
                    lblMessage.Text = $"✅ Content {newStatus.ToLower()} successfully!";
                }
                catch (Exception ex)
                {
                    lblMessage.Text = "⚠️ Error: " + ex.Message;
                }
            }
        }

        private void LogAdminAction(string title, string desc, string type, string adminName, string imagePath)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = @"
                        INSERT INTO AdminLogs (Title, Description, ActionType, ActionTakenBy, ActionDate, ImagePath)
                        VALUES (@Title, @Desc, @Type, @By, GETDATE(), @Img)";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@Title", title);
                    cmd.Parameters.AddWithValue("@Desc", desc);
                    cmd.Parameters.AddWithValue("@Type", type);
                    cmd.Parameters.AddWithValue("@By", adminName);
                    cmd.Parameters.AddWithValue("@Img", (object)imagePath ?? DBNull.Value);

                    conn.Open();
                    cmd.ExecuteNonQuery();
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = "⚠️ Log Error: " + ex.Message;
            }
        }
    }
}
