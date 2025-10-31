using System;
using System.Web;

namespace WebSiteDesign
{
    public static class ErrorHandler
    {
        public static void RedirectToErrorPage(Exception ex)
        {
            try
            {
                // Save error message to session
                HttpContext.Current.Session["ErrorMessage"] = ex.Message;

                // Log the system error for admin review
                ActivityLogger.LogSystemError("ErrorHandler.RedirectToErrorPage", ex.Message);

                // Redirect safely to ErrorPage
                HttpContext.Current.Response.Redirect("~/ErrorPage.aspx");
            }
            catch
            {
                // Fallback redirect in case session or logging fails
                HttpContext.Current.Response.Redirect("~/ErrorPage.aspx");
            }
        }
    }
}
