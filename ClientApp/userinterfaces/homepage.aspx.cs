using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;
using WebApplication1.Applicationlogic;
using WebApplication1.DataAccess;

namespace ClientApp.userinterfaces
{
    public partial class homepage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Username"] == null)
            {
                Response.Redirect("~/login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadProducts();
                LoadOrders(); 
            }
        }

        private void LoadProducts(string category = "All Categories")
        {
            ProductManager productManager = new ProductManager();
            DataTable dt;

            if (category == "All Categories")
            {
                dt = productManager.GetAllProducts();
            }
            else
            {
                dt = productManager.GetProductsByCategory(category);
            }

            gvProducts.DataSource = dt;
            gvProducts.DataBind();
        }

        protected void ddlCategory_SelectedIndexChanged(object sender, EventArgs e)
        {
            string selectedCategory = ddlCategory.SelectedItem.Value;
            LoadProducts(selectedCategory);
        }

        protected void btnSubmitQuotation_Click(object sender, EventArgs e)
        {
            bool anyInserted = false;

            foreach (GridViewRow row in gvProducts.Rows)
            {
                CheckBox chk = (CheckBox)row.FindControl("chkSelect");
                TextBox txtQty = (TextBox)row.FindControl("txtQty");

                if (chk != null && chk.Checked)
                {
                    int productId;
                    try
                    {
                        productId = Convert.ToInt32(gvProducts.DataKeys[row.RowIndex].Value);
                    }
                    catch
                    {
                        lblError.Text = "Invalid Product ID.";
                        lblError.Visible = true;
                        return;
                    }

                    int quantity;
                    if (!int.TryParse(txtQty.Text.Trim(), out quantity) || quantity <= 0)
                    {
                        lblError.Text = "Please enter a valid quantity.";
                        lblError.Visible = true;
                        return;
                    }

                    string query = "INSERT INTO Quotations (CustomerUsername, ProductId, Quantity, Status) VALUES (@CustomerUsername, @ProductId, @Quantity, @Status)";
                    SqlParameter[] parameters = new SqlParameter[]
                    {
                        new SqlParameter("@CustomerUsername", Session["Username"] ?? "guest"),
                        new SqlParameter("@ProductId", productId),
                        new SqlParameter("@Quantity", quantity),
                        new SqlParameter("@Status", "Pending")
                    };

                    DataAccessLayer dal = new DataAccessLayer();
                    dal.ExecuteNonQuery(query, parameters);

                    anyInserted = true;
                }
            }

            if (anyInserted)
            {
                lblSuccess.Text = "Quotation submitted successfully!";
                lblSuccess.Visible = true;

                
                Response.Redirect(Request.RawUrl);
            }
            else
            {
                lblError.Text = "Please select at least one product.";
                lblError.Visible = true;
            }

        }

        protected void homeback(object sender, EventArgs e)
        {
            Response.Redirect("index.aspx");
        }

        protected void btnViewOrders_Click(object sender, EventArgs e)
        {
            LoadOrders();
            pnlOrders.Visible = true;
        }

      

        protected void btnCloseOrders_Click(object sender, EventArgs e)
        {
            pnlOrders.Visible = false;
        }

        protected void btnDeleteSelected_Click(object sender, EventArgs e)
        {
            List<int> selectedIds = new List<int>();

            foreach (GridViewRow row in gvOrders.Rows)
            {
                CheckBox chk = row.FindControl("chkDelete") as CheckBox;
                if (chk != null && chk.Checked)
                {
                    int id = Convert.ToInt32(gvOrders.DataKeys[row.RowIndex].Value);
                    selectedIds.Add(id);
                }
            }

            if (selectedIds.Count > 0)
            {
                string idList = string.Join(",", selectedIds);
                string query = $"DELETE FROM Quotations WHERE Id IN ({idList})";

                var dal = new DataAccessLayer();
                dal.ExecuteNonQuery(query);

                LoadOrders();
            }
        }

        private void LoadOrders()
        {
            string username = Session["Username"]?.ToString();
            if (!string.IsNullOrEmpty(username))
            {
                var dal = new DataAccessLayer();
                string query = "SELECT * FROM Quotations WHERE CustomerUsername = @Username";
                SqlParameter[] parameters = { new SqlParameter("@Username", username) };
                DataTable dt = dal.ExecuteDataTable(query, parameters);

                gvOrders.DataSource = dt;
                gvOrders.DataBind();
            }
        }

       


        protected void btnViewproducts_Click(object sender, EventArgs e)
        {
            Response.Redirect("allproducts.aspx");
        }

    }
}
