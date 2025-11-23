using System;
using System.Web.UI;

namespace ChapterHaven
{
    public partial class Contact : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Page load logic
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            // Simple form validation
            if (string.IsNullOrEmpty(txtName.Text) ||
                string.IsNullOrEmpty(txtEmail.Text) ||
                string.IsNullOrEmpty(ddlSubject.SelectedValue) ||
                string.IsNullOrEmpty(txtMessage.Text))
            {
                lblMessage.Text = "Please fill in all required fields.";
                lblMessage.CssClass = "message-label error";
                lblMessage.Visible = true;
                return;
            }

            // Here you would typically:
            // 1. Save to database
            // 2. Send email
            // 3. Process the contact form

            // For now, just show success message
            lblMessage.Text = "Thank you for your message! We'll get back to you within 24 hours.";
            lblMessage.CssClass = "message-label success";
            lblMessage.Visible = true;

            // Clear form
            txtName.Text = "";
            txtEmail.Text = "";
            ddlSubject.SelectedIndex = 0;
            txtMessage.Text = "";
        }
    }
}