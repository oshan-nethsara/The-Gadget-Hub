<%@ Page Language="C#" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>All Products</title>
    <link href="../site.css" rel="stylesheet" type="text/css" />
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #3a3a98, #6d28d9, #9c27b0, #00bcd4);
            background-size: 400% 400%;
            animation: gradientBG 15s ease infinite;
            color: #fff;
            min-height: 100vh;
            padding: 40px 20px;
        }

        @keyframes gradientBG {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

        h1 {
            text-align: center;
            font-size: 36px;
            margin-bottom: 30px;
            letter-spacing: 1px;
        }

        .filter-section {
            text-align: center;
            margin-bottom: 30px;
        }

        .filter-section label {
            font-size: 18px;
            margin-right: 10px;
        }

        .filter-section select {
            padding: 10px 16px;
            border-radius: 8px;
            border: none;
            font-size: 16px;
            background-color: #fff;
            color: #333;
        }

        .products-container {
            display: grid;
            grid-template-columns: repeat(5, 1fr);
            gap: 20px;
            padding: 20px;
        }

        .gadget-box {
            background: rgba(255, 255, 255, 0.15);
            backdrop-filter: blur(10px);
            padding: 20px;
            border-radius: 12px;
            text-align: center;
            color: #fff;
            box-shadow: 0 6px 15px rgba(0, 0, 0, 0.2);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .gadget-box:hover {
            transform: scale(1.05);
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.4);
        }

        .gadget-box img {
    width: 80%;
    height: 120px;
    object-fit: contain;
    border-radius: 8px;
    margin: 0 auto 10px;
    display: block;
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

        @media (max-width: 1200px) {
            .products-container {
                grid-template-columns: repeat(4, 1fr);
            }
        }

        @media (max-width: 900px) {
            .products-container {
                grid-template-columns: repeat(2, 1fr);
            }
        }

        @media (max-width: 600px) {
            .products-container {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <h1>ALL AVAILABLE PRODUCTS</h1>

        <div class="filter-section">
            <label for="categoryFilter">Search by Category:</label>
            <select id="categoryFilter" runat="server">
                <option value="all">All</option>
                <option value="laptop">Laptops</option>
                <option value="mobile">Mobiles</option>
                <option value="gaming">Gaming</option>
                <option value="accessory">Accessories</option>
            </select>
        </div>
         <a href="homepage.aspx" class="back-button">Back to Manage Orders</a>
        <div class="products-container" id="productGrid">
            
            <div class="gadget-box" data-category="laptop">
                <img src="../images/laptop.jpg" alt="Laptop" />
                <h3>UltraBook Pro X1</h3>
                <p>Powerful lightweight laptop for professionals.</p>
            </div>
            <div class="gadget-box" data-category="mobile">
                <img src="../images/phone.jpg" alt="Phone" />
                <h3>Nova X5</h3>
                <p>Next-gen mobile with AI camera system.</p>
            </div>
            <div class="gadget-box" data-category="gaming">
                <img src="../images/gaming.jpg" alt="Earbuds" />
                <h3>Gaming Headphone</h3>
                <p>Noise-cancelling wireless earbuds with 24h battery.</p>
            </div>
             <div class="gadget-box" data-category="accessory">
               <img src="../images/cable.jpg" alt="cable" />
               <h3>Charging Cable</h3>
               <p>100W Fast charging 3 in 1 charging cable.</p>
            </div>
            <div class="gadget-box" data-category="laptop">
                <img src="../images/laptop.jpg" alt="Laptop" />
                <h3>UltraBook Pro X1</h3>
                <p>Powerful lightweight laptop for professionals.</p>
            </div>
            <div class="gadget-box" data-category="mobile">
                <img src="../images/phone.jpg" alt="Phone" />
                <h3>Nova X5</h3>
                <p>Next-gen mobile with AI camera system.</p>
            </div>
            <div class="gadget-box" data-category="gaming">
                <img src="../images/gaming.jpg" alt="Earbuds" />
                <h3>Gaming Headphone</h3>
                <p>Noise-cancelling wireless earbuds with 24h battery.</p>
            </div>
             <div class="gadget-box" data-category="accessory">
               <img src="../images/cable.jpg" alt="cable" />
               <h3>Charging Cable</h3>
               <p>100W Fast charging 3 in 1 charging cable.</p>
            </div>            <div class="gadget-box" data-category="laptop">
                <img src="../images/laptop.jpg" alt="Laptop" />
                <h3>UltraBook Pro X1</h3>
                <p>Powerful lightweight laptop for professionals.</p>
            </div>
            <div class="gadget-box" data-category="mobile">
                <img src="../images/phone.jpg" alt="Phone" />
                <h3>Nova X5</h3>
                <p>Next-gen mobile with AI camera system.</p>
            </div>
            <div class="gadget-box" data-category="gaming">
                <img src="../images/gaming.jpg" alt="Earbuds" />
                <h3>Gaming Headphone</h3>
                <p>Noise-cancelling wireless earbuds with 24h battery.</p>
            </div>
             <div class="gadget-box" data-category="accessory">
               <img src="../images/cable.jpg" alt="cable" />
               <h3>Charging Cable</h3>
               <p>100W Fast charging 3 in 1 charging cable.</p>
            </div>            <div class="gadget-box" data-category="laptop">
                <img src="../images/laptop.jpg" alt="Laptop" />
                <h3>UltraBook Pro X1</h3>
                <p>Powerful lightweight laptop for professionals.</p>
            </div>
            <div class="gadget-box" data-category="mobile">
                <img src="../images/phone.jpg" alt="Phone" />
                <h3>Nova X5</h3>
                <p>Next-gen mobile with AI camera system.</p>
            </div>
            <div class="gadget-box" data-category="gaming">
                <img src="../images/gaming.jpg" alt="Earbuds" />
                <h3>Gaming Headphone</h3>
                <p>Noise-cancelling wireless earbuds with 24h battery.</p>
            </div>
             <div class="gadget-box" data-category="accessory">
               <img src="../images/cable.jpg" alt="cable" />
               <h3>Charging Cable</h3>
               <p>100W Fast charging 3 in 1 charging cable.</p>
            </div>            <div class="gadget-box" data-category="laptop">
                <img src="../images/laptop.jpg" alt="Laptop" />
                <h3>UltraBook Pro X1</h3>
                <p>Powerful lightweight laptop for professionals.</p>
            </div>
            <div class="gadget-box" data-category="mobile">
                <img src="../images/phone.jpg" alt="Phone" />
                <h3>Nova X5</h3>
                <p>Next-gen mobile with AI camera system.</p>
            </div>
            <div class="gadget-box" data-category="gaming">
                <img src="../images/gaming.jpg" alt="Earbuds" />
                <h3>Gaming Headphone</h3>
                <p>Noise-cancelling wireless earbuds with 24h battery.</p>
            </div>
             <div class="gadget-box" data-category="accessory">
               <img src="../images/cable.jpg" alt="cable" />
               <h3>Charging Cable</h3>
               <p>100W Fast charging 3 in 1 charging cable.</p>
            </div>


           
        </div>

       
    </form>

    <script type="text/javascript">
        window.onload = function () {
            var categoryFilter = document.getElementById('<%= categoryFilter.ClientID %>');
            categoryFilter.addEventListener('change', function () {
                var selectedCategory = categoryFilter.value;
                var boxes = document.querySelectorAll(".gadget-box");

                boxes.forEach(function (box) {
                    if (selectedCategory === "all" || box.dataset.category === selectedCategory) {
                        box.style.display = "block";
                    } else {
                        box.style.display = "none";
                    }
                });
            });
        };
    </script>
</body>
</html>
