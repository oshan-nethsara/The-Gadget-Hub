<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="usersign.aspx.cs" Inherits="Usersign" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>User Registration</title>
    <link href="../site.css" rel="stylesheet" type="text/css" />
    <style>
   

    .form-container {
    text-align: center;
    background-color: rgba(255, 255, 255, 0.1);
    padding: 50px;
    border-radius: 16px;
    box-shadow: 0 8px 32px rgba(0, 0, 0, 0.25);
    backdrop-filter: blur(10px);
    position: absolute;
    top: 50%;
    left: 50%;
    transform: translate(-50%, -50%);
    color:#fff;
    }

    .form-container h2 {
          margin-bottom: 25px;
   margin-top: 10px;
  font-size: 22px;
  color: #ffffff;
  letter-spacing: 1px;
    }

    .form-container label {
        display: block;
        text-align: left;
        margin-bottom: 5px;
        font-size: 14px;
        color: fff;
    }

    .form-container input[type="text"],
    .form-container input[type="password"] {
        width: 100%;
        padding: 10px;
        border: none;
        border-radius: 8px;
        margin-bottom: 15px;
        background: rgba(255, 255, 255, 0.2);
        color: #fff;
        font-size: 14px;
        outline: none;
    }

    .form-container input[type="text"]::placeholder,
    .form-container input[type="password"]::placeholder {
        color: #ddd;
    }

    .form-container input[type="submit"],
    .form-container button {
        width: 100%;
        padding: 10px;
        background-color: #00bcd4;
        border: none;
        border-radius: 8px;
        color: #fff;
        font-weight: bold;
        cursor: pointer;
        font-size: 15px;
        transition: background 0.3s ease;
    }

    .form-container input[type="submit"]:hover,
    .form-container button:hover {
        background-color: #0097a7;
    }

    .form-container .message {
        margin-top: 15px;
        font-size: 14px;
        font-weight: bold;
    }
    .button-wrapper {
    display: flex;
    gap: 10px; 
    justify-content: center; 
    margin-top: 20px; 
}

.gap-button {
    padding: 10px 20px;
    font-size: 16px;
    cursor: pointer;
}

</style>

</head>
<body>
    <form id="form1" runat="server">
    <div class="form-container">
        <h2>REGISTER TO GADGET HUB</h2>

        <asp:Label ID="lblUsername" runat="server" Text="Username:"></asp:Label>
        <asp:TextBox ID="UsernameTextBox" runat="server" placeholder="Choose a username"></asp:TextBox>

        <asp:Label ID="lblPassword" runat="server" Text="Password:"></asp:Label>
        <asp:TextBox ID="PasswordTextBox" TextMode="Password" runat="server" placeholder="Enter password"></asp:TextBox>

        <asp:Label ID="lblConfirm" runat="server" Text="Confirm Password:"></asp:Label>
        <asp:TextBox ID="ConfirmPasswordTextBox" TextMode="Password" runat="server" placeholder="Re-enter password"></asp:TextBox>

        <div class="button-wrapper">
    <asp:Button ID="RegisterButton" runat="server" Text="Register" OnClick="RegisterButton_Click" CssClass="gap-button" />
    <asp:Button ID="signback" runat="server" Text="Back" OnClick="RegisterButton_BackClick" CssClass="gap-button" />
</div>

        <asp:Label ID="MessageLabel" runat="server" CssClass="message" ForeColor="White"></asp:Label>
    </div>
</form>

</body>
</html>