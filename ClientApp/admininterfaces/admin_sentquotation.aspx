<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="admin_sentquotation.aspx.cs" Inherits="ClientApp.admininterfaces.sent_quotation" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Send Quotations</title>
    <link href="../site.css" rel="stylesheet" type="text/css" />
    <style>
       

       
        .container {
            text-align: center;
            margin-top: 20px;
        }

        .container textarea {
            width: 400px;
            height: 100px;
            padding: 10px;
            font-size: 16px;
            border-radius: 8px;
            border: 1px solid #ccc;
        }

        .btn {
            background-color: #28a745;
            color: white;
            padding: 10px 18px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 16px;
            font-weight: 600;
            margin: 10px;
        }

        .btn:hover {
            background-color: #218838;
        }

        .gridview-scroll {
    height: 400px;
    overflow-y: auto;
    overflow-x: auto;
    border: 1px solid #ccc;
    border-radius: 8px;
    margin: auto;
    width: 90%; 
    background-color: white;
    box-shadow: 0 8px 20px rgba(0, 0, 0, 0.2);
}

.gridview {
    border-collapse: collapse;
    width: 100%;
    table-layout: auto; 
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

    </style>
</head>
<body>
    <div class="navbar">
        <div class="navbar-center">
            <a href="admindashboard.aspx">Customer Orders</a>
            <a href="admin_sentquotation.aspx"  style="color: #D8B4F8;" >Supplier Quotations</a>
            <a href="sendtocustomers.aspx">Final Quotations</a>
            <a href="../userinterfaces/index.aspx">Log Out</a>
        </div>
    </div>

    <form id="form1" runat="server">
        <h1>Send Quotations to Suppliers</h1>

        <div class="gridview-scroll">
            <asp:GridView ID="gvSentOrders" runat="server" AutoGenerateColumns="False" DataKeyNames="SendId" CssClass="gridview">
                <Columns>
                    <asp:TemplateField HeaderText="Select">
                        <ItemTemplate>
                            <asp:CheckBox ID="chkSelect" runat="server" />
                        </ItemTemplate>
                        <ItemStyle HorizontalAlign="Left" />
                    </asp:TemplateField>

                    <asp:BoundField DataField="SendId" HeaderText="Send ID">
                        <ItemStyle HorizontalAlign="Left" />
                    </asp:BoundField>

                    <asp:BoundField DataField="OrderDescription" HeaderText="Order Description">
                        <ItemStyle HorizontalAlign="Left" />
                    </asp:BoundField>

                    <asp:BoundField DataField="TechWorld Quotation" HeaderText="TechWorld Quotation">
                        <ItemStyle HorizontalAlign="Left" />
                    </asp:BoundField>

                    <asp:BoundField DataField="ElectroCom Quotation" HeaderText="ElectroCom Quotation">
                        <ItemStyle HorizontalAlign="Left" />
                    </asp:BoundField>

                    <asp:BoundField DataField="Gadget Central Quotation" HeaderText="Gadget Central Quotation">
                        <ItemStyle HorizontalAlign="Left" />
                    </asp:BoundField>
                </Columns>
            </asp:GridView>
        </div>
          <div class="container">
      <asp:TextBox ID="txtOrderDescription" runat="server" TextMode="MultiLine" Placeholder="Enter Order Description..."></asp:TextBox><br />
      <asp:Button ID="btnInsert" runat="server" CssClass="btn" Text="Insert Order" OnClick="btnInsert_Click" />
      <asp:Button ID="btnDeleteSelected" runat="server" CssClass="btn" Text="Delete Selected" OnClick="btnDeleteSelected_Click" />
      <br />
      <asp:Label ID="lblMessage" runat="server" ForeColor="White" />
  </div>
    </form>
</body>
</html>
