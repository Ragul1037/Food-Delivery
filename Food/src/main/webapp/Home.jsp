<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List,com.tapModel.Restaurant,com.tapModel.User" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1.0" />
<title>Restaurant Page - Food Delivery</title>

<style>
*{
    margin: 0;
    padding: 0;
    font-family: "Poppins", sans-serif;
    box-sizing: border-box;
}

/* ---------------- NAVBAR ---------------- */
.navbar{
    width: 100%;
    background: #ffffff;
    box-shadow: 0 4px 15px rgba(0,0,0,0.08);
    padding: 14px 40px;
    display: flex;
    align-items: center;
    justify-content: space-between;
    position: sticky;
    top: 0;
    z-index: 10;
}

.logo{
    font-size: 22px;
    font-weight: 700;
    color: #ff6d00;
}

.nav-links{
    display: flex;
    gap: 15px;
}
.userName{
font: bold;
font-size:20px;
padding: 8px;
color: #ff6d00;
}
.nav-links a{
    text-decoration: none;
    padding: 8px 16px;
    font-size: 15px;
    border-radius: 6px;
    transition: .3s;
    color: #333;
    font-weight: 600;
   
}

/* login button */
.login-btn{
    border: 2px solid #0077ff;
    color: #0077ff;
}

.login-btn:hover{
    background: #0077ff;
    color: #fff;
}

/* register button */
.register-btn{
    background: #ff6d00;
    color: #fff;
}

.register-btn:hover{
    background: #e55c00;
}

/* ---------------- PAGE BODY -------------- */
body{
    background: #f8f8f8;
    padding: 20px;
}


/* -------- GRID -------- */
.restaurant-list{
    display: grid;
    grid-template-columns: repeat(4, 1fr);
    gap: 25px;
    width: 100%;
    margin-top: 50px;
}

/* -------- LINK -------- */
.card-link{
    text-decoration: none;
    color: inherit;
}

/* -------- CARD -------- */
.restaurant-card{
    background: #ffffff;
    padding: 15px;
    border-radius: 16px;
    box-shadow: 0 4px 10px rgba(0,0,0,0.05);
    transition: 0.2s ease;
    cursor: pointer;
}
.restaurant-card:hover{
    transform: scale(1.03);
    box-shadow: 0 8px 20px rgba(0,0,0,0.12);
}

/* -------- IMAGE -------- */
.restaurant-img{
    width: 100%;
    height: 170px;
    background: no-repeat;
    border-radius: 12px;
    margin-bottom: 12px;
}

/* -------- TEXT -------- */
.name{
    font-size: 18px;
    font-weight: 600;
    color: #333;
    margin-bottom: 5px;
}
.rating{
    font-size: 14px;
    font-weight: 600;
    margin-bottom: 8px;
    background: #48c479;
    color: #fff;
    display: inline-block;
    padding: 3px 10px;
    border-radius: 6px;
}
.desc{
    font-size: 14px;
    color: #666;
    margin-bottom: 6px;
}
.address{
    font-size: 13px;
    color: #999;
    margin-bottom: 8px;
}
.etd{
    font-size: 13px;
    font-weight: 600;
    color: #ff6d00;
}

/* -------- RESPONSIVE ------- */
@media (max-width: 1200px){
    .restaurant-list{ grid-template-columns: repeat(3, 1fr); }
}
@media (max-width: 900px){
    .restaurant-list{ grid-template-columns: repeat(2, 1fr); }
}
@media (max-width: 600px){
    .restaurant-list{ grid-template-columns: repeat(1, 1fr); }
    .navbar{padding: 12px 20px;}
    .nav-links{gap: 8px;}
}
</style>

</head>
<body>

<!-- ▪▪▪ NAVIGATION BAR -->
<div class="navbar">
    <div class="logo">TastyGo</div>

    <div class="nav-links">
        
        
        <% User user= (User)session.getAttribute("user");
        if(user==null){
        %>
        <a href="login.jsp" class="login-btn">Login</a>
        <a href="register.jsp" class="register-btn">Register</a>
        <%}else{%>
        	<span class="userName">Hi <%=user.getName()%></span>
        	<a href="logout" class="register-btn">Logout</a>
        <% }%>
        
    </div>
</div>



<div class="restaurant-list">
<%
List<Restaurant> restaurants =
    (List<Restaurant>) request.getAttribute("restaurants");

if (restaurants != null && !restaurants.isEmpty()) {
    for (Restaurant r : restaurants) {
%>
        <a href="Menu?restaurantId=<%=r.getRestaurantId()%>" class="card-link">
            <div class="restaurant-card">
                <img src="<%= r.getImg() %>" class="restaurant-img">
                <div class="name"><%= r.getRestaurantName() %></div>
                <div class="rating"><%= r.getRating() %></div>
                <div class="desc"><%= r.getDiscption() %></div>
                <div class="address"><%= r.getAddtess() %></div>
                <div class="etd">IN <%= r.getETD() %></div>
            </div>
        </a>
<%
    }
} else {
%>
    <p style="font-size:18px;color:red;">
        No restaurants available
    </p>
<%
}
%>

</div>

</body>
</html>
