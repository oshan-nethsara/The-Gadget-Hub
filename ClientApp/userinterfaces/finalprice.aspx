<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="finalprice.aspx.cs" Inherits="WebApplication1.ClientApp.userinterfaces.finalprice" %>

<!DOCTYPE html>
<html>
<head>
    <title>Final Prices</title>
     <link href="../site.css" rel="stylesheet" type="text/css" />
    <style>
        .order-button {
            padding: 10px 20px;
            background-color: #D8B4F8;
            color: white;
            text-decoration: none;
            border-radius: 6px;
            font-weight: bold;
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
 .back-button {
     display: block;
     margin: 40px auto 20px;
     background: #4CAF50;
     padding: 12px 24px;
     color: white;
     border-radius: 8px;
     text-decoration: none;
     font-weight: bold;
     font-size: 16px;
     text-align: center;
     width: fit-content;
 }

 .back-button:hover {
     background-color: #43a047;
 }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <h1>Final Prices</h1>
         <div class="gridview-scroll">
        <asp:GridView ID="gvFinalPrices" runat="server" AutoGenerateColumns="False" CssClass="gridview">
            <Columns>
                <asp:BoundField DataField="SendID" HeaderText="Send ID" />
                <asp:BoundField DataField="OrderDescription" HeaderText="Order Description" />
                <asp:BoundField DataField="FinalPrice" HeaderText="Final Price" />
            </Columns>
        </asp:GridView>
            
             </div>
         <a href="homepage.aspx" class="back-button">Back to Manage Orders</a>
    </form>
</body>
</html>
