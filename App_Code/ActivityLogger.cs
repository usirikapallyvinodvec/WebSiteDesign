using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web;
using System.IO;

namespace WebSiteDesign
{
    public static class ActivityLogger
    {
        // Connection string to your AdminDB database
        private static readonly string connStr = ConfigurationManager.ConnectionStrings["AdminDB"].ConnectionString;

        /// <summary>
        /// Logs user activity (e.g., page visits, logins, actions) into AdminActivityLogs table.
        /// </summary>
        public static void LogActivity(string username, string activity)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = "INSERT INTO AdminActivityLogs (Username, ActivityDescription, ActivityDate) VALUES (@Username, @ActivityDescription, @ActivityDate)";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@Username", username);
                        cmd.Parameters.AddWithValue("@ActivityDescription", activity);
                        cmd.Parameters.AddWithValue("@ActivityDate", DateTime.Now);

                        conn.Open();
                        cmd.ExecuteNonQuery();
                    }
                }
            }
            catch (Exception ex)
            {
                // If SQL logging fails, write details to fallback text file
                LogSystemError("ActivityLogger.LogActivity", ex.Message);
            }
        }

        /// <summary>
        /// Logs system errors to a local text file in App_Data/ErrorLog.txt.
        /// </summary>
        public static void LogSystemError(string location, string errorMessage)
        {
            try
            {
                string logDir = HttpContext.Current.Server.MapPath("~/App_Data");
                if (!Directory.Exists(logDir))
                {
                    Directory.CreateDirectory(logDir);
                }

                string logPath = Path.Combine(logDir, "ErrorLog.txt");

                // Build formatted log entry
                string logEntry = string.Format("{0}: [{1}] - {2}{3}",
                    DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss"),
                    location,
                    errorMessage,
                    Environment.NewLine);

                File.AppendAllText(logPath, logEntry);
            }
            catch
            {
                // Fail silently to prevent recursive errors
            }
        }
    }
}
