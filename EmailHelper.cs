using System;
using System.Net;
using System.Net.Mail;
using System.Configuration;

public static class EmailHelper
{
    public static bool SendMail(string to, string subject, string body)
    {
        try
        {
            string smtpHost = ConfigurationManager.AppSettings["SMTPHost"];
            int smtpPort = int.Parse(ConfigurationManager.AppSettings["SMTPPort"]);
            string smtpUser = ConfigurationManager.AppSettings["SMTPUser"];
            string smtpPass = ConfigurationManager.AppSettings["SMTPPassword"];
            string fromEmail = ConfigurationManager.AppSettings["FromEmail"];
            bool enableSSL = bool.Parse(ConfigurationManager.AppSettings["EnableSSL"]);

            using (MailMessage mail = new MailMessage())
            {
                mail.From = new MailAddress(fromEmail);
                mail.To.Add(to);
                mail.Subject = subject;
                mail.Body = body;
                mail.IsBodyHtml = true;

                using (SmtpClient smtp = new SmtpClient(smtpHost, smtpPort))
                {
                    smtp.Credentials = new NetworkCredential(smtpUser, smtpPass);
                    smtp.EnableSsl = enableSSL;
                    smtp.Send(mail);
                }
            }
            return true;
        }
        catch (Exception ex)
        {
            // log error if needed
            return false;
        }
    }
}
