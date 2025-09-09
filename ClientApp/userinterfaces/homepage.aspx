<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="homepage.aspx.cs" Inherits="ClientApp.userinterfaces.homepage" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Homepage</title>
    <style>
       

        .sidebar {
    background-color: white;
    padding: 20px;
    border-radius: 8px;
    box-shadow: 0 0 8px rgba(0,0,0,0.1);
    display: flex;
    flex-direction: column;
    gap: 15px;
    height: fit-content;
    min-width: 180px;
}


        

        form {
            padding: 20px;
            max-width: 1000px;
            margin: auto;
            background-color: white;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
            border-radius: 10px;
            margin-top:120px;
        }

        h2 {
            text-align: center;
            color: #2c3e50;
            margin-bottom: 30px;
        }

      .gridview {
    width: 100%;
    border-collapse: collapse;
}


      .gridview-container {
    max-width: 800px;
    max-height: 400px;
    overflow-y: auto;
    padding: 15px;
    box-sizing: border-box;
    background-color: #f9f9f9; 
    border: 1px solid #ccc;
    border-radius: 8px;
}


     .gridview th, .gridview td {
    padding: 10px;
    text-align: left;
    border: 1px solid #ddd;
}
.gridview th {
    background-color: #f2f2f2;
}
       .gridview tr:hover {
    background-color: #f1f1f1;
}


        input[type="text"], input[type="number"] {
            width: 50px;
            padding: 5px;
            text-align: center;
        }

        input[type="checkbox"] {
            transform: scale(1.2);
        }

      .button-wrapper {
    display: flex;
    flex-direction: column;
    align-items: center;
    gap: 12px;
    margin-top: 20px;
}


      .submitbutton {
    background-color: #00bcd4;
    color: white;
    width: 300px;
    border: none;
    padding: 10px 25px;
    font-size: 16px;
    border-radius: 6px;
    cursor: pointer;
    transition: background-color 0.3s ease;
}
.submitbutton:hover {
    background-color: #0097a7;
}
    .backbutton {
    background-color: #f44336;
    color: white;
    border: none;
    width: 300px;
    padding: 10px 25px;
    font-size: 16px;
    border-radius: 6px;
    cursor: pointer;
    transition: background-color 0.3s ease;
}
.backbutton:hover {
    background-color: #d32f2f;
}


        .category-dropdown {
            text-align: center;
            margin-top: 10px;
        }

        .category-dropdown select {
            padding: 10px 15px;
            font-size: 16px;
            border: 1px solid #ccc;
            border-radius: 6px;
            background-color: #fff;
            color: #333;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
            transition: border-color 0.3s, box-shadow 0.3s;
        }

        .category-dropdown select:focus {
            border-color: #007bff;
            outline: none;
            box-shadow: 0 0 5px rgba(0, 123, 255, 0.5);
        }

.order-button {
    background-color: #4CAF50;
    color: white;
    border: none;
    width: 300px;                  
    height: 48px;                    
    line-height: 48px;               
    font-size: 16px;
    font-weight: bold;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    border-radius: 6px;
    cursor: pointer;
    text-decoration: none;
    display: inline-block;           
    text-align: center;
    box-sizing: border-box;         
    transition: background-color 0.3s ease;
}

.order-button:hover {
    background-color: #388e3c;
}

        
      
          
    </style>
    <link href="../site.css" rel="stylesheet" type="text/css" />

</head>
<body>

   <form id="form1" runat="server">

    <div style="display: flex; width: 100%; height: 100%; gap: 20px;">
        <div class="navbar">
    
    <div class="navbar-center">
        <a href="homefirst.aspx">Home</a>
        <a href="homepage.aspx"style="color: #D8B4F8;">Manage Orders</a>
        <a href="aboutus.aspx">About Us</a>      
        <a href="index.aspx">Log Out</a>
           
    </div>
    
</div>

        
        <div style="flex: 1;">
            <h2>Available Tech Products</h2>

            <div class="category-dropdown">
                <asp:DropDownList ID="ddlCategory" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlCategory_SelectedIndexChanged">
                    <asp:ListItem Text="All Categories" Value="All Categories" />
                    <asp:ListItem Text="Phones" Value="Phone" />
                    <asp:ListItem Text="Tablets" Value="Tablet" />
                    <asp:ListItem Text="Laptops" Value="Laptop" />
                    <asp:ListItem Text="Accessories" Value="Accessories" />
                    <asp:ListItem Text="Gaming" Value="Gaming" />
                </asp:DropDownList>
            </div>

            <div class="gridview-container">
                <asp:GridView ID="gvProducts" runat="server" AutoGenerateColumns="False" CssClass="gridview" DataKeyNames="Id">
                    <Columns>
                        <asp:BoundField DataField="Id" HeaderText="Product Id" />
                        <asp:BoundField DataField="Name" HeaderText="Name" />
                        <asp:BoundField DataField="Category" HeaderText="Category" />
                        <asp:BoundField DataField="Price" HeaderText="Price Range" />
                        <asp:TemplateField HeaderText="Quantity">
                            <ItemTemplate>
                                <asp:TextBox ID="txtQty" runat="server" Text="1" Width="50px" />
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Select">
                            <ItemTemplate>
                                <asp:CheckBox ID="chkSelect" runat="server" />
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>

            <div class="button-wrapper">
                <asp:Button ID="btnSubmitQuotation" runat="server" Text="Submit Quotation" OnClick="btnSubmitQuotation_Click" CssClass="submitbutton" />
            </div>
        </div>

        <div style="flex: 1;">
            <asp:Panel ID="pnlOrders" runat="server" Visible="false">
                <h3 style="text-align:center;">Your Submitted Orders</h3>
                <div class="gridview-container">
                    <asp:GridView ID="gvOrders" runat="server" AutoGenerateColumns="False"
              CssClass="gridview"
              DataKeyNames="Id">
    <Columns>
        <asp:TemplateField HeaderText="Delete">
            <ItemTemplate>
                <asp:CheckBox ID="chkDelete" runat="server" />
            </ItemTemplate>
        </asp:TemplateField>

        <asp:BoundField DataField="Id" HeaderText="ID" ReadOnly="True" />
        <asp:BoundField DataField="CustomerUsername" HeaderText="Customer Username" ReadOnly="True" />
        <asp:BoundField DataField="ProductId" HeaderText="Product ID" />
        <asp:BoundField DataField="Quantity" HeaderText="Quantity" />
        <asp:BoundField DataField="Status" HeaderText="Status" />
    </Columns>
</asp:GridView>

<div style="text-align:center; margin-top:10px;">
    <asp:Button ID="btnDeleteSelected" runat="server" Text="Delete Selected Orders"
                CssClass="backbutton" OnClick="btnDeleteSelected_Click" />
</div>

                    <div style="text-align:center; margin-top:15px;">
                        <asp:Button ID="btnCloseOrders" runat="server" Text="Close" CssClass="backbutton" OnClick="btnCloseOrders_Click" />
                    </div>
                </div>
            </asp:Panel>

            <asp:Panel ID="pnlOrderControls" runat="server" Visible="true">
                <div class="button-wrapper">
                    <asp:Button ID="btnViewOrders" runat="server" Text="Manage My Orders" CssClass="order-button" OnClick="btnViewOrders_Click" />
<a href="finalprice.aspx" class="order-button">View Quotations</a>


                     <asp:Button ID="viewimages" runat="server" Text="View Products" CssClass="order-button" OnClick="btnViewproducts_Click" />
                    
                </div>
            </asp:Panel>
        </div>
    </div>

    <br />
    <asp:Label ID="lblSuccess" runat="server" ForeColor="Green" Visible="false" />
    <asp:Label ID="lblError" runat="server" ForeColor="Red" Visible="false" />
</form>


    
</body>
</html>
