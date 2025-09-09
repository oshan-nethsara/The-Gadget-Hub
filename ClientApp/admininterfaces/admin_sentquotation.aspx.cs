using System;
using System.Web.UI.WebControls;
using WebApplication1.Applicationlogic;

namespace ClientApp.admininterfaces
{
    public partial class sent_quotation : System.Web.UI.Page
    {
        SentQuotToSuppliers logic = new SentQuotToSuppliers();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadOrders();
            }
        }

        private void LoadOrders()
        {
            gvSentOrders.DataSource = logic.GetAllSentQuotations();
            gvSentOrders.DataBind();
        }

        protected void btnInsert_Click(object sender, EventArgs e)
        {
            string orderText = txtOrderDescription.Text.Trim();
            if (orderText != "")
            {
                logic.InsertOrder(orderText);
                lblMessage.Text = "Order inserted successfully.";
                txtOrderDescription.Text = "";
                LoadOrders();
            }
            else
            {
                lblMessage.Text = "Please enter order description.";
            }
        }

        protected void btnDeleteSelected_Click(object sender, EventArgs e)
        {
            foreach (GridViewRow row in gvSentOrders.Rows)
            {
                CheckBox chk = (CheckBox)row.FindControl("chkSelect");
                if (chk != null && chk.Checked)
                {
                    int id = Convert.ToInt32(gvSentOrders.DataKeys[row.RowIndex].Value);
                    logic.DeleteOrder(id);
                }
            }
            LoadOrders();
        }
    }
}
