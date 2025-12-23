<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String orderId = (String) request.getAttribute("orderId");
    if(orderId == null) orderId = request.getParameter("orderId");
    if(orderId == null) orderId = "#123456";
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Order Confirmed </title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<style>

*{margin:0;padding:0;box-sizing:border-box;font-family:"Poppins",sans-serif;}

/* Background */
body{
  background: #f0f0f0;
background: linear-gradient(nulldeg, rgba(240, 240, 240, 1) 0%, rgba(194, 187, 165, 1) 100%);
    display:flex;
    height:100vh;
    align-items:center;
    justify-content:center;
    overflow:hidden;
}

/* Container Card */
.card{
    background: #57C785;
background: linear-gradient( 135deg, #F0FF00 10%, #58CFFB 100%);;
    width:380px;
    padding:45px 35px;
    border-radius:22px;
    text-align:center;
    color:#fff;
    position:relative;
    animation:popCard 0.7s ease forwards;
    box-shadow:0 0 30px rgba(252,128,25,0.25);
}

/* Swiggy Orange Border Glow */
.card::before{
    content:"";
    position:absolute;
    inset:-2px;
    border-radius:25px;
    background:linear-gradient(135deg,#fc8019,#ff9b4a,#fc8019);
    z-index:-1;
    opacity:0.65;
}

/* Delivery Icon Animation */
.circle{
    width:120px;
    height:120px;
    background: linear-gradient( 135deg, #70F570 10%, #49C628 100%);;
    margin:0 auto 18px;
    border-radius:50%;
    display:flex;
    align-items:center;
    justify-content:center;
    animation:popIn 0.7s ease-out forwards;
    transform:scale(.3);
    opacity:0;
    box-shadow:0 0 35px rgba(252,128,25,.6);
}

/* Tick */
.tick{
    width:60px;
    height:60px;
    border-radius:50%;
    border:6px solid #fff;
    border-top-color:transparent;
    animation:spin 1.2s ease infinite;
    position:relative;
}
.tick::after{
    content:"✓";
    font-size:32px;
    font-weight:900;
    color:#fff;
    position:absolute;
    top:8px;
    left:13px;
}

/* Heading */
h1{
    font-size:26px;
    margin-bottom:12px;
    color:linear-gradient( 135deg, #81FBB8 10%, #28C76F 100%);
}

/* Text */
p{font-size:15px;margin-bottom:16px;line-height:23px;}

/* Order ID */
.order-id{
    font-size:14px;
    color:#fff;
    background:#2a2a2a;
    padding:8px 14px;
    border-radius:10px;
    display:inline-block;
    margin-bottom:25px;
    border-left:4px solid #fc8019;
}

/* Buttons */
.btn-row{display:flex;gap:10px;justify-content:center;flex-wrap:wrap;}

.btn{
    padding:10px 20px;
    border-radius:25px;
    font-size:14px;
    cursor:pointer;
    border:none;
    transition:.2s;
    display:flex;
    align-items:center;
    gap:5px;
}

/* Home Button */
.btn-primary{
    background:#fc8019;
    color:#1a1a1a;
    font-weight:600;
}
.btn-primary:hover{
    background:#ff933f;
    transform:translateY(-2px);
}

/* Orders Button */
.btn-ghost{
    background:transparent;
    border:1px solid #fc8019;
    color:#fc8019;
}
.btn-ghost:hover{
    background:#fc8019;
    color:#111;
}

/* Info */
.small-text{
    color:#777;
    margin-top:18px;
    font-size:11px;
}

/* Floating particles */
.dot{
    position:absolute;
    width:8px;height:8px;
    background:#fc8019;
    border-radius:50%;
    box-shadow:0 0 12px #fc8019;
    animation:float 3s infinite alternate ease-in-out;
}

/* Random glowing dots */
.dot:nth-child(1){top:18%;left:10%;animation-delay:.3s;}
.dot:nth-child(2){top:75%;left:80%;animation-delay:.9s;}
.dot:nth-child(3){top:20%;left:75%;animation-delay:1.4s;}
.dot:nth-child(4){top:60%;left:15%;animation-delay:2s;}

/* Animations */
@keyframes popIn{0%{transform:scale(.3);opacity:0;}60%{transform:scale(1.1);}100%{transform:scale(1);opacity:1;}}
@keyframes spin{0%{transform:rotate(0);}100%{transform:rotate(360deg);}}
@keyframes float{from{transform:translateY(0);}to{transform:translateY(-18px);}}
@keyframes popCard{from{transform:scale(.85);opacity:.3;}to{transform:scale(1);opacity:1;}}

</style>
</head>

<body>

<!-- floating glow elements -->
<span class="dot"></span><span class="dot"></span><span class="dot"></span><span class="dot"></span>

<div class="card">
    <div class="circle">
        <div class="tick"></div>
    </div>

    <h1>Order Confirmed!</h1>
    <p>Your meal is being prepared 🍽 <br> Get ready for delicious food.</p>

    <div class="order-id">ORDER ID: <strong><%= orderId %></strong></div>

    <div class="btn-row">
        <form action="home" method="get">
            <button class="btn btn-primary">🏠 Back to Home</button>
        </form>

        <form action="MyOrdersServlet" method="get">
            <button class="btn btn-ghost">📦 View Orders</button>
        </form>
    </div>

    <div class="small-text">You'll get delivery updates soon...</div>
</div>

</body>
</html>
