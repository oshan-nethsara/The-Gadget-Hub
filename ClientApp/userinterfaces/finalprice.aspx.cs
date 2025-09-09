using System;
using System.Data;
using System.Data.SqlClient;
using WebApplication1.DataAccess;

namespace WebApplication1.ClientApp.userinterfaces
{
    public partial class finalprice : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadFinalPrices();
            }
        }

        private void LoadFinalPrices()
        {
            string username = Session["Username"]?.ToString();
            if (!string.IsNullOrEmpty(username))
            {
                var dal = new DataAccessLayer();
                string query = "SELECT SendID, OrderDescription, FinalPrice FROM SentQuotations WHERE OrderDescription LIKE @Username";
                SqlParameter[] parameters = {
                    new SqlParameter("@Username", "%" + username + "%")
                };

                DataTable dt = dal.ExecuteDataTable(query, parameters);
                gvFinalPrices.DataSource = dt;
                gvFinalPrices.DataBind();
            }
        }
    }
}
