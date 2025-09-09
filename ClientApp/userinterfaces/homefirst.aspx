<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="homefirst.aspx.cs" Inherits="ClientApp.userinterfaces.homefirst" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>The Gadget Hub</title>
    <style>
        
        .content {
    text-align: center;
    color: white;
    margin-top: 70px;
    font-size: 80px; 
    font-weight: 800;
    line-height: 1.2;
    letter-spacing: -1px;
opacity: 0;
    transform: translateY(30px);
    animation: fadeInUp 1.2s ease-out forwards;
}

@keyframes fadeInUp {
    to {
        opacity: 1;
        transform: translateY(0);
    }
}
.what-we-do {
    background-color: rgba(255, 255, 255, 0.1);
    border: 2px solid white;
    border-radius: 10px;
    padding: 20px;
    color: #fff;
    max-width: 800px;
    margin: 40px auto;
    text-align: center;
}

.what-we-do h2 {
    font-size: 36px;
    
}
.what-we-do p {
    font-size: 20px;
    margin-bottom: 30px;
}

.gadgets-showcase {
    display: flex;
    justify-content: center;
    gap: 30px;
    margin: 40px auto;
    flex-wrap: wrap;
    max-width: 1000px;
}

.gadget-box {
    background: rgba(255, 255, 255, 0.15); 
    backdrop-filter: blur(10px); 
    -webkit-backdrop-filter: blur(10px); 
    padding: 20px;
    border-radius: 16px;
    width: 280px;
    text-align: center;
    box-shadow: 0 6px 20px rgba(0, 0, 0, 0.3);
    transition: transform 0.3s ease, background 0.3s ease;
    color: #fff; 
}


.gadget-box:hover {
    transform: scale(1.05);
    background: rgba(255, 255, 255, 0.25);
}


.gadget-box img {
    max-width: 200px;
    max-height: 200px;
    object-fit: cover;
    border-radius: 8px;
}

.gadget-box h2 {
    margin-top: 15px;
    color: #fff;
}

.gadget-box p {
    color: #fff;
    font-size: 18px;
}

    </style>
     <link href="../site.css" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="form1" runat="server">
<div class="navbar">
    
    <div class="navbar-center">
        <a href="homefirst.aspx"style="color: #D8B4F8;">Home</a>
        <a href="homepage.aspx">Manage Orders</a>
        <a href="aboutus.aspx">About Us</a>      
        <a href="index.aspx">Log Out</a>
           
    </div>
    
</div>
        <div class="content">
            Welcome to The
            <br />Gadget Hub Webpage!
</div>

        <div class="what-we-do">
    <h2>What We Do</h2>
    <p>
        At Gadget Hub, we bring you the latest tech products at competitive prices. Whether you're a gadget lover or a tech beginner, we’re here to help you discover and own the best electronics on the market.
    </p>
</div>

<div class="gadgets-showcase">
    <div class="gadget-box">
        <img src="../images/phone.jpg" alt="Smartphones/Tablets"/>
        <h2>Smartphones/Tablets</h2>
        <p>Explore our wide range of smartphones with cutting-edge features and sleek designs.</p>
    </div>
    <div class="gadget-box">
        <img src="../images/laptop.jpg" alt="Laptops" />
        <h2>Laptops</h2>
        <p>High-performance laptops for work, play, and everything in between.</p>
    </div>
    <div class="gadget-box">
        <img src="../images/gaming.jpg" alt="Gaming Accessories" />
        <h2>Gaming Accessories</h2>
        <p>Every gaming accessories you need !</p>
    </div>
    <div class="gadget-box">
    <img src="../images/cable.jpg" alt="Accessories" />
    <h2>Accessories</h2>
    <p>Charging cables/ back vovers/ phone hodlders etc.</p>
</div>
</div>

    </form>
</body>
</html>
