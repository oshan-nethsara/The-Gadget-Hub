using System;
using WebApplication1.Applicationlogic;

public partial class Usersign : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        MessageLabel.Text = "";
    }

    protected void RegisterButton_Click(object sender, EventArgs e)
    {
       
        string username = UsernameTextBox.Text.Trim();
        string password = PasswordTextBox.Text.Trim();
        string confirmPassword = ConfirmPasswordTextBox.Text.Trim();

        // ❗ Validate empty fields
        if ( 
            string.IsNullOrEmpty(username) ||
            string.IsNullOrEmpty(password) ||
            string.IsNullOrEmpty(confirmPassword))
        {
            MessageLabel.Text = "All fields are required.";
            return;
        }

        // ❗ Password match validation
        if (password != confirmPassword)
        {
            MessageLabel.Text = "Passwords do not match.";
            return;
        }

        // ✅ Register user via UserManager
        var manager = new UserManager();
        string result = manager.RegisterUser(username, password);

        if (result == "success")
        {
            // Redirect to login page after successful registration
            Response.Redirect("userlogin.aspx");
        }
        else
        {
            MessageLabel.Text = result;
        }
    }
    protected void RegisterButton_BackClick(object sender, EventArgs e)
    {
            Response.Redirect("index.aspx");
        } 
    
}
