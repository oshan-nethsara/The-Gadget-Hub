using System;
using System.Web.UI.WebControls;
using WebApplication1.Applicationlogic;
using System.Data;

namespace ClientApp.supplierinterfaces
{
    public partial class vieworders : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string username = Session["username"]?.ToString();
                string role = Session["role"]?.ToString();

                if (role != "supplier" || string.IsNullOrEmpty(username))
                {
                    Response.Redirect("../userinterfaces/login.aspx");
                    return;
                }

                LoadOrders();
            }
        }

        private void LoadOrders()
        {
            string supplier = Session["username"].ToString();
            DataTable dt = senquottoadmins.GetOrdersForSupplier(supplier);
            gvOrders.DataSource = dt;
            gvOrders.DataBind();
        }

        protected void gvOrders_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvOrders.EditIndex = e.NewEditIndex;
            LoadOrders();
        }

        protected void gvOrders_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvOrders.EditIndex = -1;
            LoadOrders();
        }

        protected void gvOrders_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int sendId = Convert.ToInt32(gvOrders.DataKeys[e.RowIndex].Value);
            GridViewRow row = gvOrders.Rows[e.RowIndex];
            TextBox txtQuote = (TextBox)row.FindControl("txtQuote");
            string quote = txtQuote.Text.Trim();

            string supplier = Session["username"].ToString();
            senquottoadmins.UpdateSupplierQuotation(sendId, supplier, quote);

            gvOrders.EditIndex = -1;
            LoadOrders();
        }
    }
}
