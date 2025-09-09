using System;
using WebApplication1.Applicationlogic;

namespace ClientApp
{
    public partial class userlogin : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string username = txtUsername.Text.Trim();
            string password = txtPassword.Text.Trim();

            string role = UserLogin.ValidateUser(username, password);

            if (role != null)
            {
                Session["username"] = username;
                Session["role"] = role;

                if (role == "user")
                {
                    Response.Redirect("homefirst.aspx");
                }
                else if (role == "admin")
                {
                    Response.Redirect("../admininterfaces/admindashboard.aspx");
                }
                else if (role == "supplier")
                {
                    Session["SupplierUsername"] = username; 
                    Response.Redirect("../supplierinterfaces/vieworders.aspx");
                }
            }
            else
            {
                lblError.Text = "Invalid username or password!";
                lblError.Visible = true;
            }
        }


        protected void RegisterButton_BackClick(object sender, EventArgs e)
        {
            Response.Redirect("usersign.aspx");
        }
    }
}
