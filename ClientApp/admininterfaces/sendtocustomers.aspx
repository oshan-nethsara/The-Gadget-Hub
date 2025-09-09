<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="sendtocustomers.aspx.cs" Inherits="ClientApp.admininterfaces.sendtocustomers" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Send to Customers</title>
    <link href="../site.css" rel="stylesheet" />
    <style>
        h1 {
            text-align: center;
            color: white;
            margin-bottom: 20px;
        }
        .grid-container {
            width: 900px;
            margin: auto;
            overflow-y: auto;
            max-height: 400px;
            border: 1px solid #ccc;
            background-color: white;
            border-radius: 12px;
        }

        .gridview {
            width: 100%;
            border-collapse: collapse;
        }

        .gridview th, .gridview td {
            padding: 12px;
            border: 1px solid #ddd;
            text-align: center;
        }

        .gridview th {
            background-color: #f2f2f2;
            position: sticky;
            top: 0;
            z-index: 1;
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

        .textbox {
            width: 120px;
            padding: 4px;
        }
    </style>
</head>
<body>
     <div class="navbar">
     <div class="navbar-center">
         <a href="admindashboard.aspx">Customer Orders</a>
         <a href="admin_sentquotation.aspx">Supplier Quotations</a>
         <a href="sendtocustomers.aspx"style="color: #D8B4F8;">Final Quotations</a>
          <a href="../userinterfaces/index.aspx">Log Out</a>
     </div>
 </div>
    <form id="form1" runat="server">
        <h1>Send Final Prices to Customers</h1>

        <div class="grid-container">
          <asp:GridView ID="gvFinalPrices" runat="server" AutoGenerateColumns="False" DataKeyNames="SendID"
              OnRowEditing="gvFinalPrices_RowEditing"
              OnRowUpdating="gvFinalPrices_RowUpdating"
              OnRowCancelingEdit="gvFinalPrices_RowCancelingEdit"
              CssClass="gridview">
    <Columns>
        <asp:BoundField DataField="SendID" HeaderText="Send ID" ReadOnly="true" />
        <asp:BoundField DataField="OrderDescription" HeaderText="Order Description" ReadOnly="true" />

        <asp:TemplateField HeaderText="Final Price">
            <ItemTemplate>
                <%# Eval("FinalPrice") %>
            </ItemTemplate>
            <EditItemTemplate>
                <asp:TextBox ID="txtFinalPrice" runat="server" Text='<%# Bind("FinalPrice") %>' TextMode="MultiLine" />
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
    </form>
</body>
</html>
