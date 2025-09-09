using System;
using System.Web.UI.WebControls;
using WebApplication1.Applicationlogic;

namespace ClientApp.admininterfaces
{
    public partial class sendtocustomers : System.Web.UI.Page
    {
        sendtocustomerslogic logic = new sendtocustomerslogic();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindGrid();
            }
        }

        private void BindGrid()
        {
            gvFinalPrices.DataSource = logic.GetCustomerSendOrders();
            gvFinalPrices.DataBind();
        }

        protected void gvFinalPrices_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvFinalPrices.EditIndex = e.NewEditIndex;
            BindGrid();
        }

        protected void gvFinalPrices_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvFinalPrices.EditIndex = -1;
            BindGrid();
        }

        protected void gvFinalPrices_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int sendID = Convert.ToInt32(gvFinalPrices.DataKeys[e.RowIndex].Value);
            GridViewRow row = gvFinalPrices.Rows[e.RowIndex];
            TextBox txtFinalPrice = (TextBox)row.FindControl("txtFinalPrice");

            string newPrice = txtFinalPrice.Text.Trim();

            // Optionally validate input
            if (newPrice.Contains("<") || newPrice.Contains(">"))
            {
                // display error message (optional)
                return;
            }

            logic.UpdateFinalPrice(sendID, newPrice);

            gvFinalPrices.EditIndex = -1;
            BindGrid();
        }
    }
}
