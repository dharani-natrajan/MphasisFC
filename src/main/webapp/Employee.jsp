<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Employee Order - Mphasis Cafeteria</title>
   
    <!-- Razorpay -->
    <script src="https://checkout.razorpay.com/v1/checkout.js"></script>
   
    <!-- Bootstrap 5 CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
   
    <!-- FontAwesome CDN -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
   
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
   
    <style>
        :root {
            /* Colors from reference image */
            --primary-purple: #7C5CDB;
            --primary-pink: #E84393;
            --accent-cyan: #4FD1C5;
            --dark-bg: #1E1E2E;
            --card-bg: rgba(255, 255, 255, 0.95);
            --shadow-soft: 0 8px 32px rgba(0, 0, 0, 0.3);
            --shadow-hover: 0 16px 48px rgba(124, 92, 219, 0.4);
            --gradient-purple-pink: linear-gradient(135deg, #7C5CDB, #E84393);
        }
       
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
       
        html, body {
            height: 100%;
            width: 100%;
            overflow-x: hidden;
        }
       
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 50%, #f093fb 100%);
            position: relative;
            overflow-y: auto;
            padding-bottom: 120px;
        }
       
        /* Animated Background Orbs */
        body::before {
            content: '';
            position: fixed;
            top: -50%;
            right: -50%;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle, rgba(232, 67, 147, 0.15) 0%, transparent 70%);
            animation: rotate 30s linear infinite;
            pointer-events: none;
            z-index: 0;
        }
       
        body::after {
            content: '';
            position: fixed;
            bottom: -50%;
            left: -50%;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle, rgba(79, 209, 197, 0.1) 0%, transparent 70%);
            animation: rotate 40s linear infinite reverse;
            pointer-events: none;
            z-index: 0;
        }
       
        @keyframes rotate {
            from { transform: rotate(0deg); }
            to { transform: rotate(360deg); }
        }
       
        /* Main Container */
        .main-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 2rem;
            position: relative;
            z-index: 10;
        }
       
        /* Header Section */
        .page-header {
            background: var(--card-bg);
            backdrop-filter: blur(20px);
            border-radius: 24px;
            padding: 2rem;
            margin-bottom: 2rem;
            box-shadow: var(--shadow-soft);
            border: 2px solid rgba(255, 255, 255, 0.3);
            text-align: center;
            animation: slideDown 0.6s ease-out;
        }
       
        @keyframes slideDown {
            from {
                opacity: 0;
                transform: translateY(-20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
       
        .page-header::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 6px;
            background: var(--gradient-purple-pink);
        }
       
        .logo-image {
            max-width: 180px;
            height: auto;
            margin-bottom: 1rem;
            filter: drop-shadow(0 4px 12px rgba(124, 92, 219, 0.2));
        }
       
        .page-title {
            font-size: 2rem;
            font-weight: 700;
            background: var(--gradient-purple-pink);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            margin: 0;
        }
       
        /* Menu Grid */
        .menu-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
            gap: 1.5rem;
            margin-bottom: 2rem;
            animation: slideUp 0.6s ease-out 0.2s both;
        }
       
        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
       
        /* Food Card */
        .food {
            background: var(--card-bg);
            backdrop-filter: blur(20px);
            border-radius: 20px;
            padding: 1.5rem;
            box-shadow: var(--shadow-soft);
            transition: all 0.3s ease;
            border: 2px solid rgba(255, 255, 255, 0.3);
            position: relative;
            overflow: hidden;
        }
       
        .food::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: var(--gradient-purple-pink);
            transform: scaleX(0);
            transition: transform 0.3s ease;
        }
       
        .food:hover {
            transform: translateY(-8px);
            box-shadow: var(--shadow-hover);
        }
       
        .food:hover::before {
            transform: scaleX(1);
        }
       
        /* Food Icon */
        .food-icon {
            width: 80px;
            height: 80px;
            margin: 0 auto 1rem;
            border-radius: 20px;
            background: linear-gradient(135deg, rgba(124, 92, 219, 0.1), rgba(232, 67, 147, 0.1));
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2.5rem;
            color: var(--primary-purple);
        }
       
        /* Food Name */
        .food-name {
            font-size: 1.25rem;
            font-weight: 700;
            color: #2d3748;
            margin-bottom: 0.75rem;
            text-align: center;
        }
       
        /* Food Price */
        .food-price {
            font-size: 1.5rem;
            font-weight: 700;
            background: var(--gradient-purple-pink);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            text-align: center;
            margin-bottom: 1rem;
        }
       
        /* Stock Badge */
        .stock-badge {
            display: inline-block;
            padding: 0.25rem 0.75rem;
            border-radius: 12px;
            font-size: 0.75rem;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            margin-bottom: 1rem;
        }
       
        .stock-unlimited {
            background: linear-gradient(135deg, rgba(16, 185, 129, 0.15), rgba(16, 185, 129, 0.1));
            color: #10b981;
            border: 1px solid rgba(16, 185, 129, 0.3);
        }
       
        .stock-limited {
            background: linear-gradient(135deg, rgba(255, 193, 7, 0.15), rgba(255, 193, 7, 0.1));
            color: #f59e0b;
            border: 1px solid rgba(255, 193, 7, 0.3);
        }
       
        /* Quantity Controls */
        .quantity-controls {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 1rem;
            background: linear-gradient(135deg, rgba(124, 92, 219, 0.1), rgba(232, 67, 147, 0.1));
            padding: 0.75rem 1rem;
            border-radius: 50px;
            border: 2px solid rgba(124, 92, 219, 0.2);
        }
       
        .qty-btn {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            border: none;
            background: var(--gradient-purple-pink);
            color: white;
            font-weight: 700;
            font-size: 1.2rem;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            justify-content: center;
        }
       
        .qty-btn:hover {
            transform: scale(1.1);
            box-shadow: 0 4px 12px rgba(124, 92, 219, 0.4);
        }
       
        .qty-btn:active {
            transform: scale(0.95);
        }
       
        .qty {
            min-width: 50px;
            text-align: center;
            font-size: 1.5rem;
            font-weight: 700;
            color: #2d3748;
        }
       
        /* Sticky Cart Bar */
        .cart-bar {
            position: fixed;
            bottom: 0;
            left: 0;
            right: 0;
            background: rgba(30, 30, 46, 0.95);
            backdrop-filter: blur(20px);
            padding: 1.5rem 2rem;
            box-shadow: 0 -8px 32px rgba(0, 0, 0, 0.4);
            border-top: 2px solid rgba(124, 92, 219, 0.5);
            z-index: 1000;
            animation: slideUpCart 0.6s ease-out 0.4s both;
        }
       
        @keyframes slideUpCart {
            from {
                opacity: 0;
                transform: translateY(100%);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
       
        .cart-content {
            max-width: 1200px;
            margin: 0 auto;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 2rem;
        }
       
        .cart-total {
            display: flex;
            align-items: center;
            gap: 1rem;
        }
       
        .total-label {
            font-size: 1rem;
            color: rgba(255, 255, 255, 0.8);
            font-weight: 500;
        }
       
        .total-amount {
            font-size: 2rem;
            font-weight: 700;
            color: white;
            display: flex;
            align-items: center;
            gap: 0.25rem;
        }
       
        .currency-symbol {
            font-size: 1.5rem;
            color: var(--accent-cyan);
        }
       
        #total {
            color: var(--accent-cyan);
        }
       
        /* Proceed Button */
        .btn-proceed {
            padding: 1rem 2.5rem;
            background: linear-gradient(135deg, #10b981, #059669);
            color: white;
            border: none;
            border-radius: 50px;
            font-weight: 700;
            font-size: 1.1rem;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 8px 24px rgba(16, 185, 129, 0.4);
            display: flex;
            align-items: center;
            gap: 0.75rem;
            white-space: nowrap;
        }
       
        .btn-proceed:hover {
            transform: translateY(-3px);
            box-shadow: 0 12px 32px rgba(16, 185, 129, 0.6);
        }
       
        .btn-proceed:active {
            transform: translateY(-1px);
        }
       
        /* Empty State */
        .empty-state {
            background: var(--card-bg);
            backdrop-filter: blur(20px);
            border-radius: 24px;
            padding: 4rem 2rem;
            text-align: center;
            box-shadow: var(--shadow-soft);
            border: 2px solid rgba(255, 255, 255, 0.3);
        }
       
        .empty-icon {
            width: 120px;
            height: 120px;
            margin: 0 auto 2rem;
            border-radius: 50%;
            background: linear-gradient(135deg, rgba(124, 92, 219, 0.1), rgba(232, 67, 147, 0.1));
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 4rem;
            color: var(--primary-purple);
            animation: pulse-icon 2s ease-in-out infinite;
        }
       
        @keyframes pulse-icon {
            0%, 100% { transform: scale(1); }
            50% { transform: scale(1.05); }
        }
       
        .empty-state h3 {
            font-size: 1.75rem;
            font-weight: 700;
            color: #2d3748;
            margin-bottom: 0.75rem;
        }
       
        .empty-state p {
            font-size: 1rem;
            color: #6c757d;
            margin: 0;
        }
       
        /* Responsive Design */
        @media (max-width: 768px) {
            .main-container {
                padding: 1rem;
            }
           
            .menu-grid {
                grid-template-columns: 1fr;
            }
           
            .cart-content {
                flex-direction: column;
                gap: 1rem;
            }
           
            .cart-total {
                width: 100%;
                justify-content: center;
            }
           
            .btn-proceed {
                width: 100%;
                justify-content: center;
            }
           
            .page-title {
                font-size: 1.5rem;
            }
           
            .logo-image {
                max-width: 140px;
            }
        }
    </style>
   
   
<script>
function updateQty(id, change){
    let q=document.getElementById("qty"+id)
    let v=parseInt(q.innerText)
    if(v+change>=0){
        q.innerText=v+change
        calculateTotal()
    }
}

function calculateTotal(){
    let total=0
    let rows=document.getElementsByClassName("food")
    for(let r of rows){
        let price=parseFloat(r.dataset.price)
        let qty=parseInt(r.querySelector(".qty").innerText)
        total+=price*qty
    }
    document.getElementById("total").innerText=total.toFixed(2)
}
function showQR(){
	 let amt = document.getElementById("total").innerText;
	 if(amt == "0"){
	   alert("Select food");
	   return;
	 }

	 let upi =
	 "upi://pay?pa=dharanin2706@okaxis&pn=Dharani%20Cafeteria&am="+amt+"&cu=INR";

	 document.getElementById("qrImg").src =
	 "https://api.qrserver.com/v1/create-qr-code/?size=250x250&data="
	 + encodeURIComponent(upi);

	 document.getElementById("qrBox").style.display="block";
	}

	function paymentDone(){
	 window.location="order_pending.jsp";
	}

</script>
</head>

<body>
    <div class="main-container">
        <!-- Header Section -->
        <div class="page-header">
            <img src="https://upload.wikimedia.org/wikipedia/commons/4/43/Mphasis_-_The_Next_Applied.png"
                 alt="Mphasis Logo"
                 class="logo-image">
            <h1 class="page-title">Today's Menu 🍽️</h1>
        </div>
       
        <!-- Menu Grid -->
        <div class="menu-grid">
            <%
            Connection con=null;
            PreparedStatement ps=null;
            ResultSet rs=null;

            String sessionType=request.getParameter("session");
            if(sessionType==null) sessionType="LUNCH";

            try{
                Class.forName("com.mysql.cj.jdbc.Driver");
                con=DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/cafeteria_db",
                    "root","root@39"
                );

                String sql=
                    "SELECT m.id,m.name,m.base_price,d.stock_qty " +
                    "FROM menu_items m " +
                    "JOIN daily_schedule d ON m.id=d.menu_item_id " +
                    "WHERE m.is_active=TRUE " +
                    "AND d.available_date=CURDATE() " +
                    "AND d.session_type=?";

                ps=con.prepareStatement(sql);
                ps.setString(1,sessionType);
                rs=ps.executeQuery();

                boolean hasItems = false;
                while(rs.next()){
                    hasItems = true;
                    int id=rs.getInt("id");
                    String name=rs.getString("name");
                    double price=rs.getDouble("base_price");
                    Integer stock=rs.getObject("stock_qty")==null?-1:rs.getInt("stock_qty");
            %>

            <div class="food" data-price="<%=price%>">
                <!-- Food Icon -->
                <div class="food-icon">
                    <i class="fas fa-utensils"></i>
                </div>
               
                <!-- Food Name -->
                <div class="food-name"><%=name%></div>
               
                <!-- Food Price -->
                <div class="food-price">₹<%=String.format("%.2f", price)%></div>
               
                <!-- Stock Badge -->
                <div style="text-align: center; margin-bottom: 1rem;">
                    <% if(stock == -1) { %>
                        <span class="stock-badge stock-unlimited">
                            <i class="fas fa-infinity"></i> Unlimited
                        </span>
                    <% } else { %>
                        <span class="stock-badge stock-limited">
                            <i class="fas fa-box"></i> <%=stock%> left
                        </span>
                    <% } %>
                </div>
               
                <!-- Quantity Controls -->
                <div class="quantity-controls">
                    <button class="qty-btn" onclick="updateQty(<%=id%>,-1,<%=stock%>)">
                        <i class="fas fa-minus"></i>
                    </button>
                    <span class="qty" id="qty<%=id%>">0</span>
                    <button class="qty-btn" onclick="updateQty(<%=id%>,1,<%=stock%>)">
                        <i class="fas fa-plus"></i>
                    </button>
                </div>
            </div>

            <%
                }
               
                if(!hasItems) {
            %>
                    <div class="empty-state" style="grid-column: 1 / -1;">
                        <div class="empty-icon">
                            <i class="fas fa-calendar-times"></i>
                        </div>
                        <h3>No Menu Available</h3>
                        <p>There are no food items scheduled for today. Please check back later!</p>
                    </div>
            <%
                }
               
            }catch(Exception e){
                out.print("<div class='empty-state' style='grid-column: 1 / -1;'>");
                out.print("<div class='empty-icon'><i class='fas fa-exclamation-triangle'></i></div>");
                out.print("<h3>Error Loading Menu</h3>");
                out.print("<p>" + e.getMessage() + "</p>");
                out.print("</div>");
            }finally{
                if(rs!=null)rs.close();
                if(ps!=null)ps.close();
                if(con!=null)con.close();
            }
            %>
        </div>
    </div>
   
    <!-- Sticky Cart Bar -->
    <div class="cart-bar">
        <div class="cart-content">
            <div class="cart-total">
                <span class="total-label">Total Amount:</span>
                <div class="total-amount">
                    <span class="currency-symbol">₹</span>
                    <span id="total">0.00</span>
                </div>
            </div>
   <button class="btn-proceed" onclick="showQR()">
    <span>Proceed to Pay</span>
    <i class="fas fa-arrow-right"></i>
</button>

        </div>
    </div>
   <!-- QR PAYMENT POPUP (ADDED ONLY, NO OTHER CHANGES) -->
<div id="qrBox" style="
 display:none;
 position:fixed;
 inset:0;
 background:rgba(0,0,0,0.6);
 z-index:9999;
">

 <div style="
 background:white;
 width:360px;
 margin:8% auto;
 padding:25px;
 text-align:center;
 border-radius:16px;
 box-shadow:0 20px 40px rgba(0,0,0,0.3);
 ">

   <h4 style="margin-bottom:10px;">Scan & Pay</h4>

   <p style="font-size:14px;color:#555">
     Pay to <b>dharanin2706@okaxis</b>
   </p>

   <img id="qrImg" width="260" style="margin:15px 0"/>

   <p style="font-size:13px;color:#777">
     Scan using GPay / PhonePe / Paytm
   </p>

   <button class="btn btn-success w-100 mt-2" onclick="paymentDone()">
     I Have Paid
   </button>

 </div>
</div>
   
    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>