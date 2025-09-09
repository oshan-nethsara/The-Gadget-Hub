<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="admindashboard.aspx.cs" Inherits="ClientApp.admininterfaces.admindashboard" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Admin Dashboard</title>
    <link href="../site.css" rel="stylesheet" type="text/css" />
    <style>
        h1 {
            color: white;
            text-align: center;
   
            margin-bottom: 30px;
        }

        .search-box {
            text-align: center;
            margin-bottom: 20px;
        }

        .search-box input[type="text"] {
            padding: 10px 14px;
            border-radius: 8px;
            border: none;
            width: 280px;
            font-size: 16px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
        }

        .export-btn {
            margin-left: 10px;
            background-color: #28a745;
            color: white;
            padding: 10px 18px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
            font-weight: 600;
            font-size: 16px;
            transition: background 0.3s ease;
            text-decoration: none;
        }

        .export-btn:hover {
            background-color: #218838;
        }

               .gridview-scroll {
    height: 500px;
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
            <a href="admindashboard.aspx" style="color: #D8B4F8;">Customer Orders</a>
            <a href="admin_sentquotation.aspx">Supplier Quotations</a>
            <a href="sendtocustomers.aspx">Final Quotations</a>
             <a href="../userinterfaces/index.aspx">Log Out</a>
        </div>
    </div>

    <form id="form1" runat="server">
        <h1>Customer Quotations</h1>

        <div class="search-box">
            <asp:TextBox ID="txtSearchUsername" runat="server" Placeholder="Enter Customer Username" CssClass="search-input" />
            <asp:Button ID="btnSearch" runat="server" Text="Search" OnClick="btnSearch_Click" CssClass="export-btn" />
            <a href="admindashboard.aspx" class="export-btn">Refresh</a>
            <asp:Button ID="btnExport" runat="server" Text="Export to .txt" OnClick="btnExport_Click" CssClass="export-btn" />
            <asp:Button ID="btnDeleteSelected" runat="server" Text="Delete Selected Orders" 
    CssClass="export-btn" OnClick="btnDeleteSelected_Click" />
        </div>
 <div class="gridview-scroll">
     <asp:GridView ID="gvQuotations" runat="server"
    AutoGenerateColumns="False"
    DataKeyNames="Id"
    OnRowDataBound="gvQuotations_RowDataBound"
    CssClass="gridview"
    Width="100%">
    <Columns>
     
        <asp:TemplateField HeaderText="Select">
            <ItemTemplate>
                <asp:CheckBox ID="chkSelect" runat="server" />
            </ItemTemplate>
        </asp:TemplateField>

        <asp:BoundField DataField="Id" HeaderText="Quotation ID" />
        <asp:BoundField DataField="CustomerUsername" HeaderText="Customer" />
        <asp:BoundField DataField="ProductId" HeaderText="Product ID" />
        <asp:BoundField DataField="Quantity" HeaderText="Quantity" />

<asp:TemplateField HeaderText="Status">
    <ItemTemplate>
        <asp:DropDownList ID="ddlStatus" runat="server" AutoPostBack="true"
            OnSelectedIndexChanged="ddlStatus_SelectedIndexChanged">
            <asp:ListItem Text="Pending" Value="Pending" />
            <asp:ListItem Text="Received" Value="Received" />
        </asp:DropDownList>
    </ItemTemplate>
</asp:TemplateField>
    </Columns>
</asp:GridView>
     </div>
    </form>
</body>
</html>
