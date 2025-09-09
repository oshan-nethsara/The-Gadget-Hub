<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="vieworders.aspx.cs" Inherits="ClientApp.supplierinterfaces.vieworders" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
     <link href="../site.css" rel="stylesheet" type="text/css" />
    <title>Supplier Orders</title>
    <style>
        .gridview textarea {
            width: 100%;
            height: 100px;
            font-family: Arial;
            font-size: 14px;
        }
        .gridview-scroll {
    height: 550px;
    overflow-y: auto;
    overflow-x: auto;
    border: 1px solid #ccc;
    border-radius: 8px;
    margin: auto;
    width: 90%; /* Responsive full width */
    background-color: white;
    box-shadow: 0 8px 20px rgba(0, 0, 0, 0.2);
}

.gridview {
    border-collapse: collapse;
    width: 100%; /* Fill parent container */
    table-layout: auto; /* No fixed widths */
}

.gridview th,
.gridview td {
    border: 1px solid #ddd;
    padding: 12px;
    text-align: left;
    color: #333;
    background-color: white;
}

.gridview th {
    position: sticky;
    top: 0;
    z-index: 2;
    background-color: #f2f2f2;
}

      
        .edit-buttons  {
     background-color: #28a745;
     color: white;
     padding: 10px 18px;
     border: none;
     border-radius: 8px;
     cursor: pointer;
     font-size: 16px;
     font-weight: 600;
     margin: 10px;
     text-decoration:none;
 }

   .edit-buttons:hover {
     background-color: #218838;
 }

    h1 {
     color: white;
     text-align: center;
 
     margin-bottom: 30px;
 }
    </style>
</head>
<body>
    
     <div class="navbar">
     <div class="navbar-center">
         <a href="vieworders.aspx"style="color: #D8B4F8;">View Orders</a>
        
         <a href="../userinterfaces/index.aspx">Log Out</a>
     </div>
 </div>
    <form id="form1" runat="server">
        <div class="main-content">
         <h1>Send Quotations to Admins</h1>
              <div class="gridview-scroll">
        <asp:GridView ID="gvOrders" runat="server" AutoGenerateColumns="False" DataKeyNames="SendId"
                      OnRowEditing="gvOrders_RowEditing"
                      OnRowUpdating="gvOrders_RowUpdating"
                      OnRowCancelingEdit="gvOrders_RowCancelingEdit"
                      CssClass="gridview">
            <Columns>
                <asp:BoundField DataField="SendId" HeaderText="Send ID" ReadOnly="true" />
                <asp:BoundField DataField="OrderDescription" HeaderText="Order Description" ReadOnly="true" />

                <asp:TemplateField HeaderText="Your Quotation">
                    <ItemTemplate>
                        <%# Eval("SupplierQuotation") %>
                    </ItemTemplate>
                    <EditItemTemplate>
                        <asp:TextBox ID="txtQuote" runat="server" Text='<%# Bind("SupplierQuotation") %>' TextMode="MultiLine" />
                    </EditItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField>
                    <ItemTemplate>
                        <asp:LinkButton ID="btnEdit" runat="server" CommandName="Edit" Text="Edit" CssClass="edit-buttons" />
                    </ItemTemplate>
                   <EditItemTemplate>
    <div style="display: flex; gap: 10px;">
        <asp:LinkButton ID="btnUpdate" runat="server" CommandName="Update" Text="Save" CssClass="edit-buttons" />
        <asp:LinkButton ID="btnCancel" runat="server" CommandName="Cancel" Text="Cancel" CssClass="edit-buttons" />
    </div>
</EditItemTemplate>

                </asp:TemplateField>
            </Columns>
        </asp:GridView>
                  </div>
             </div>
    </form>
       
</body>
</html>
