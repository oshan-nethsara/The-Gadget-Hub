<%@ Page Language="C#" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>About Us - Gadget Hub</title>
    <link href="../site.css" rel="stylesheet" type="text/css" />
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #3a3a98, #6d28d9, #9c27b0, #00bcd4);
            background-size: 400% 400%;
            animation: gradientBG 15s ease infinite;
            min-height: 100vh;
            padding-top: 100px;
        }

        @keyframes gradientBG {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

        .about-container {
            max-width: 800px;
            margin: 0 auto;
            background-color: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.25);
            color: white;
            text-align: center;
        }

        .about-container h1 {
            margin-bottom: 20px;
            font-size: 36px;
            letter-spacing: 1px;
        }

        .info {
            font-size: 18px;
            line-height: 1.8;
        }

        .social-links {
            margin-top: 20px;
        }

        .social-links a {
            margin: 0 10px;
            text-decoration: none;
            color: #fff;
            font-weight: bold;
            font-size: 18px;
            transition: color 0.3s ease;
        }

        .social-links a:hover {
            color: #00e5ff;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
      
       <div class="navbar">
    
    <div class="navbar-center">
        <a href="homefirst.aspx">Home</a>
        <a href="homepage.aspx">Manage Orders</a>
        <a href="aboutus.aspx"style="color: #D8B4F8;">About Us</a>      
        <a href="index.aspx">Log Out</a>
           
    </div>
    
</div>

     
        <div class="about-container">
            <h1>About Gadget Hub</h1>
            <div class="info">
                <p><strong>Company Name:</strong> Gadget Hub (Pvt) Ltd</p>
                <p><strong>Phone:</strong> +94 77 123 4567</p>
                <p><strong>Location:</strong> 123 Tech Avenue, Colombo, Sri Lanka</p>
            </div>

            <div class="social-links">
                <a href="#">Facebook</a>
                <a href="#">Instagram</a>
                <a href="#">Twitter</a>
            </div>
        </div>
    </form>
</body>
</html>
