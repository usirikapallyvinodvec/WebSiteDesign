using System;
using System.Drawing;
using System.Drawing.Imaging;
using System.Web;

namespace WebSiteDesign.Admin
{
    /// <summary>
    /// CaptchaHandler – dynamically generates CAPTCHA image for login page.
    /// </summary>
    public class CaptchaHandler : IHttpHandler, System.Web.SessionState.IRequiresSessionState
    {
        public void ProcessRequest(HttpContext context)
        {
            // Generate random CAPTCHA text (6 characters)
            string captcha = GenerateCaptchaText(6);

            // Store in session for later validation
            context.Session["Captcha"] = captcha;

            // Create CAPTCHA image
            using (Bitmap bmp = new Bitmap(160, 60))
            using (Graphics g = Graphics.FromImage(bmp))
            {
                g.Clear(Color.White);

                // Draw CAPTCHA text
                using (Font font = new Font("Arial", 26, FontStyle.Bold | FontStyle.Italic))
                {
                    g.DrawString(captcha, font, Brushes.DarkBlue, 10, 10);
                }

                // Add random noise lines
                Random rand = new Random();
                for (int i = 0; i < 8; i++)
                {
                    Pen pen = new Pen(Color.Gray, 1);
                    g.DrawLine(pen,
                        rand.Next(0, bmp.Width), rand.Next(0, bmp.Height),
                        rand.Next(0, bmp.Width), rand.Next(0, bmp.Height));
                }

                // Add some random dots for noise
                for (int i = 0; i < 150; i++)
                {
                    int x = rand.Next(0, bmp.Width);
                    int y = rand.Next(0, bmp.Height);
                    bmp.SetPixel(x, y, Color.FromArgb(rand.Next()));
                }

                // Output as image
                context.Response.ContentType = "image/png";
                bmp.Save(context.Response.OutputStream, ImageFormat.Png);
            }
        }

        private string GenerateCaptchaText(int length)
        {
            const string chars = "ABCDEFGHJKLMNPQRSTUVWXYZ23456789";
            Random random = new Random();
            char[] result = new char[length];
            for (int i = 0; i < length; i++)
            {
                result[i] = chars[random.Next(chars.Length)];
            }
            return new string(result);
        }

        public bool IsReusable => false;
    }
}
