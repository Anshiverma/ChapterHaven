using System;
using System.Web.UI;

namespace ChapterHaven
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text;

            // Simple hardcoded check for demo
            if (email == "admin@chapterhaven.com" && password == "admin123")
            {
                Session["UserEmail"] = email;
                Response.Redirect("Default.aspx"); // Redirect to home page
            }
            else
            {
                lblMessage.Text = "Invalid email or password!";
                lblMessage.Visible = true;
            }
        }
    }
}