using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Web.UI;
using System.Web.UI.WebControls;
using WebApplication1.DataAccess;

namespace ClientApp.admininterfaces
{
    public partial class admindashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCustomerQuotations();
            }
        }

        private void LoadCustomerQuotations()
        {
            string query = "SELECT * FROM Quotations";
            DataAccessLayer dal = new DataAccessLayer();
            DataTable dt = dal.ExecuteDataTableadmin(query);

            gvQuotations.DataSource = dt;
            gvQuotations.DataBind();
        }


        protected void btnSearch_Click(object sender, EventArgs e)
        {
            string username = txtSearchUsername.Text.Trim();
            string query = "SELECT * FROM Quotations WHERE CustomerUsername = @username";

            SqlParameter[] parameters = {
                new SqlParameter("@username", username)
            };

            DataAccessLayer dal = new DataAccessLayer();
            DataTable dt = dal.ExecuteDataTableadmin(query, parameters);

            gvQuotations.DataSource = dt;
            gvQuotations.DataBind();

            ViewState["FilteredData"] = dt; 
        }

        protected void btnExport_Click(object sender, EventArgs e)
        {
            DataTable dt = ViewState["FilteredData"] as DataTable;

            if (dt != null && dt.Rows.Count > 0)
            {
               
                string username = dt.Rows[0]["CustomerUsername"].ToString().Trim();
                string quotationId = dt.Rows[0]["Id"].ToString(); 
                string fileName = $"{username}_quotation.txt";

               
                string folderPath = @"D:\ICBT\Assigments\SOC\customer quotations\";
                string filePath = Path.Combine(folderPath, fileName);

                using (StreamWriter writer = new StreamWriter(filePath, false))
                {
                    writer.WriteLine("_____________GADGET HUB_________________");
                    writer.WriteLine($"Quotation ID - {quotationId}");
                    writer.WriteLine($"Customer Name - {username}");
                    writer.WriteLine();

                    foreach (DataRow row in dt.Rows)
                    {
                        string productId = row["ProductId"].ToString();
                        string quantity = row["Quantity"].ToString();

                        
                        writer.WriteLine($"• Product ID {productId}  x{quantity}");
                    }
                }

              
                Response.Clear();
                Response.ContentType = "text/plain";
                Response.AppendHeader("Content-Disposition", $"attachment; filename={fileName}");
                Response.TransmitFile(filePath);
                Response.End();
            }
        }

        protected void ddlStatus_SelectedIndexChanged(object sender, EventArgs e)
        {
            DropDownList ddl = (DropDownList)sender;
            GridViewRow row = (GridViewRow)ddl.NamingContainer;

            int quotationId = Convert.ToInt32(gvQuotations.DataKeys[row.RowIndex].Value);
            string newStatus = ddl.SelectedValue;

            string query = "UPDATE Quotations SET Status = @Status WHERE Id = @Id";
            DataAccessLayer dal = new DataAccessLayer();
            dal.ExecuteNonQuery(query, new SqlParameter[]
            {
        new SqlParameter("@Status", newStatus),
        new SqlParameter("@Id", quotationId)
            });

           
        }

        protected void gvQuotations_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                DropDownList ddl = (DropDownList)e.Row.FindControl("ddlStatus");
                if (ddl != null)
                {
                    string currentStatus = DataBinder.Eval(e.Row.DataItem, "Status")?.ToString();
                    if (!string.IsNullOrEmpty(currentStatus))
                    {
                        ListItem item = ddl.Items.FindByText(currentStatus);
                        if (item != null)
                            ddl.ClearSelection();
                        item.Selected = true;
                    }
                }
            }
        }

        protected void btnDeleteSelected_Click(object sender, EventArgs e)
        {
            List<int> selectedIds = new List<int>();

            foreach (GridViewRow row in gvQuotations.Rows)
            {
                CheckBox chk = row.FindControl("chkSelect") as CheckBox;
                if (chk != null && chk.Checked)
                {
                    int id = Convert.ToInt32(gvQuotations.DataKeys[row.RowIndex].Value);
                    selectedIds.Add(id);
                }
            }

            if (selectedIds.Count > 0)
            {
                string idList = string.Join(",", selectedIds);
                string query = $"DELETE FROM Quotations WHERE Id IN ({idList})";

                DataAccessLayer dal = new DataAccessLayer();
                dal.ExecuteNonQueryRaw(query); 

                LoadCustomerQuotations(); 
            }
        }








    }
}
