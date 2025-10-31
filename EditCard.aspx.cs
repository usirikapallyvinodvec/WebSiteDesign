using System;
using System.Configuration;
using System.Data.SqlClient;
using System.IO;

namespace WebSiteDesign
{
    public partial class EditCard : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["AdminDB"].ConnectionString;
        int cardId;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Request.QueryString["ID"] != null)
            {
                cardId = Convert.ToInt32(Request.QueryString["ID"]);
            }
            else
            {
                Response.Redirect("AdminCards.aspx");
            }

            if (!IsPostBack)
            {
                LoadCardData();
            }
        }

        private void LoadCardData()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = "SELECT PageName, Title, Description, ImagePath FROM SecurityAwareness WHERE ID = @ID";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@ID", cardId);
                conn.Open();
                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    txtPageName.Text = dr["PageName"].ToString();
                    txtTitle.Text = dr["Title"].ToString();
                    txtDescription.Text = dr["Description"].ToString();
                    imgPreview.ImageUrl = dr["ImagePath"].ToString();
                }
            }
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            string imagePath = imgPreview.ImageUrl;

            // ✅ If new image is uploaded, save it
            if (fileImage.HasFile)
            {
                string folderPath = Server.MapPath("~/Images/");
                if (!Directory.Exists(folderPath))
                {
                    Directory.CreateDirectory(folderPath);
                }

                string fileName = Path.GetFileName(fileImage.FileName);
                string savePath = Path.Combine(folderPath, fileName);
                fileImage.SaveAs(savePath);
                imagePath = "~/Images/" + fileName;
            }

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = "UPDATE SecurityAwareness SET PageName=@PageName, Title=@Title, Description=@Description, ImagePath=@ImagePath WHERE ID=@ID";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@PageName", txtPageName.Text.Trim());
                cmd.Parameters.AddWithValue("@Title", txtTitle.Text.Trim());
                cmd.Parameters.AddWithValue("@Description", txtDescription.Text.Trim());
                cmd.Parameters.AddWithValue("@ImagePath", imagePath);
                cmd.Parameters.AddWithValue("@ID", cardId);
                conn.Open();
                cmd.ExecuteNonQuery();
            }

            // ✅ Redirect back to Admin Page
            Response.Redirect("AdminCards.aspx");
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            Response.Redirect("AdminCards.aspx");
        }
    }
}
