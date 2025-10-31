using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace WebSiteDesign
{
    public partial class AdminCards : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["AdminDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCards();
            }
        }

        private void LoadCards()
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = "SELECT ID, PageName, Title, Description, ImagePath FROM SecurityAwareness ORDER BY ID DESC";
                    SqlDataAdapter da = new SqlDataAdapter(query, conn);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    if (dt.Rows.Count == 0)
                    {
                        // Add a default placeholder card
                        dt.Rows.Add(0, "SecurityAwareness", "No Articles Found",
                            "Add new security awareness content from your admin dashboard.",
                            "~/Images/default.jpg");
                    }

                    rptAdminCards.DataSource = dt;
                    rptAdminCards.DataBind();
                }
            }
            catch (Exception ex)
            {
                Response.Redirect("ErrorPage.html?msg=" + Server.UrlEncode(ex.Message));
            }
        }

        protected void rptAdminCards_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "EditCard")
            {
                Response.Redirect("EditCard.aspx?ID=" + id);
            }
            else if (e.CommandName == "DeleteCard")
            {
                DeleteCard(id);
                LoadCards();
            }
        }

        private void DeleteCard(int id)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = "DELETE FROM SecurityAwareness WHERE ID = @ID";
                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@ID", id);
                    conn.Open();
                    cmd.ExecuteNonQuery();
                }
            }
            catch (Exception ex)
            {
                Response.Redirect("ErrorPage.html?msg=" + Server.UrlEncode(ex.Message));
            }
        }
    }
}
