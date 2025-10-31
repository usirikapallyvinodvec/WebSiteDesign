using System;
using System.IO;
using System.Web;
using System.Web.Routing;

namespace WebSiteDesgin
{
    public class Global : HttpApplication
    {
        void Application_Start(object sender, EventArgs e)
        {
            RegisterRoutes(RouteTable.Routes);
        }

        private static void RegisterRoutes(RouteCollection routes)
        {
            routes.MapPageRoute("RansomwareRoute", "ransomware-awareness.html", "~/RansomwareDetails.aspx");
            routes.MapPageRoute("PhishingRoute", "phishing-awareness.html", "~/PhishingDetails.aspx");
            routes.MapPageRoute("PasswordSecurityRoute", "password-security.html", "~/DangerousPasswordDetails.aspx");

        }


        void Application_Error(object sender, EventArgs e)
        {
            Exception ex = Server.GetLastError();

            // ✅ Avoid redirect loop
            string currentUrl = HttpContext.Current.Request.Url.AbsolutePath.ToLower();
            if (currentUrl.Contains("errorpage.aspx"))
                return;

            // ✅ Ensure App_Data exists
            string logDir = Server.MapPath("~/App_Data");
            if (!Directory.Exists(logDir))
                Directory.CreateDirectory(logDir);

            string logFile = Path.Combine(logDir, "ErrorLog.txt");

            try
            {
                File.AppendAllText(logFile,
                    "[{DateTime.Now}] {ex.Message}{Environment.NewLine}{ex.StackTrace}{Environment.NewLine}" +
                    "----------------------------------------" + Environment.NewLine);
            }
            catch
            {
                // ignore logging errors
            }

            // ✅ Redirect to error page safely
            Server.ClearError();
            string safeMsg = HttpUtility.UrlEncode(ex.Message);
            Response.Redirect("~/ErrorPage.aspx?msg=" + safeMsg, false);
            Context.ApplicationInstance.CompleteRequest();
        }
    }
}
