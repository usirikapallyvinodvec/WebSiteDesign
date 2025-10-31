using System;
using System.IO;
using System.Web;
using System.Web.Routing;

namespace WebSiteDesign
{
    public class Global : HttpApplication
    {
        void Application_Start(object sender, EventArgs e)
        {
            // Register application routes (optional)
            RegisterRoutes(RouteTable.Routes);
        }

        private void RegisterRoutes(RouteCollection routes)
        {
            routes.MapPageRoute("DefaultRoute", "Default", "~/Default.aspx");
            routes.MapPageRoute("SecurityAwarenessRoute", "SecurityAwareness", "~/SecurityAwareness.aspx");
            routes.MapPageRoute("AdminRoute", "Admin", "~/Admin/Dashboard.aspx");
        }

        void Application_Error(object sender, EventArgs e)
        {
            Exception ex = Server.GetLastError();

            // Avoid redirect loops
            string currentUrl = HttpContext.Current.Request.Url.AbsolutePath.ToLower();
            if (currentUrl.Contains("errorpage.aspx"))
                return;

            // Log errors
            string logDir = Server.MapPath("~/App_Data");
            if (!Directory.Exists(logDir))
                Directory.CreateDirectory(logDir);

            string logFile = Path.Combine(logDir, "ErrorLog.txt");
            try
            {
                File.AppendAllText(logFile,
                    $"[{DateTime.Now}] {ex.Message}\n{ex.StackTrace}\n---------------------------\n");
            }
            catch { }

            Server.ClearError();

            string safeMsg = HttpUtility.UrlEncode(ex.Message);
            Response.Redirect($"~/ErrorPage.aspx?msg={safeMsg}", false);
            Context.ApplicationInstance.CompleteRequest();
        }
    }
}
