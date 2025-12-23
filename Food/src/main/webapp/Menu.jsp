<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List,com.tapModel.Menu" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Menu Page</title>

<style>
    *{
        margin: 0;
        padding: 0;
        font-family: "Poppins", sans-serif;
        box-sizing: border-box;
    }

    body{
        background: #fafafa;
        padding: 20px;
    }

    h1{
        font-size: 28px;
        margin-bottom: 20px;
        color: orange;
        
    }
.navbar{
    width: 100%;
    background: #ffffff;
    box-shadow: 0 4px 15px rgba(0,0,0,0.08);
    padding: 14px 40px;
    display: flex;
    
    z-index: 10;
}

.logo{
    font-size: 25px;
    font-weight: 700;
    color: #ff6d00;
   justify-content: space-between;
    
}
.register-btn{
     text-decoration: none;
    color: red;
    padding-left:80px;
      
   
    
    
}
    /* ---------- GRID CONTAINER ---------- */
    .menu-list{
        display: grid;
        grid-template-columns: repeat(4, 1fr); 
        gap: 25px;
        width: 100%;
        margin-top: 40px;
    }
.menu-card img {
     width: 100%;
    height: 170px;
    background: no-repeat;
    border-radius: 12px;
    margin-bottom: 12px;
}
    /* ---------- MENU CARD ---------- */
    .menu-card{
        background: #ffffff;
        padding: 0 0 15px 0;
        border-radius: 16px;
        box-shadow: 0 4px 10px rgba(0,0,0,0.05);
        transition: 0.2s ease;
        cursor: pointer;
    }

    .menu-card:hover{
        transform: translateY(-5px);
        box-shadow: 0 6px 18px rgba(0,0,0,0.12);
        border-bottom-left-radius: 15px;
    }

    /* ---------- DISH IMAGE ---------- */
    .dish-img{
        width: 100%;
        height: 160px;
        background-size: cover;
        background-position: center;
        border-radius: 16px 16px 0 0;
        margin-bottom: 12px;
        border-radius: 15px;
    }

    /* ---------- CONTENT AREA ---------- */
    .dish-name{
        font-size: 18px;
        font-weight: 600;
        color: #333;
        padding: 0 15px;
        margin-bottom: 5px;
    }

    .rating{
        font-size: 14px;
        background: #48c479;
        color: #fff;
        display: inline-block;
        padding: 3px 10px;
        border-radius: 6px;
        margin: 0 15px 8px 15px;
        font-weight: 600;
    }

    .desc{
        font-size: 14px;
        color: #777;
        padding: 0 15px;
        margin-bottom: 8px;
    }

    .price{
        font-size: 16px;
        font-weight: 700;
        color: #ff6d00;
        padding: 0 15px;
        margin-bottom: 12px;
    }

    /* ---------- ADD TO CART BUTTON ---------- */
    .add-btn{
        background: #ff6d00;
        color: white;
        border: none;
        padding: 10px 15px;
        width: 90%;
        margin: 0 auto;
        display: block;
        border-radius: 8px;
        font-size: 14px;
        cursor: pointer;
    }

    .add-btn:hover{
        background: #e95f00;
    }

    /* ---------- RESPONSIVE ---------- */
    @media (max-width: 1200px){
        .menu-list{
            grid-template-columns: repeat(3, 1fr);
        }
    }

    @media (max-width: 900px){
        .menu-list{
            grid-template-columns: repeat(2, 1fr);
        }
    }

    @media (max-width: 600px){
        .menu-list{
            grid-template-columns: repeat(1, 1fr);
        }
    }
</style>
</head>

<body>

<div class="navbar">
    <div class="logo">Menu<a href="home" class="register-btn">Go Back Restaurant</a></div>

</div>

<div class="menu-list">

<%
    List<Menu> menuList =(List<Menu>)request.getAttribute("menus");

    for(Menu m : menuList){

       
%>

    <div class="menu-card">
    
        <img src="<%=m.getImg()%>"alt="Menu Image"calss="dish-img">
        <div class="dish-name"><%= m.getItemName() %></div>

        <div class="rating">⭐ 4.4</div>

        <div class="desc"><%= m.getCategory() %></div>

        <div class="price">₹ <%= m.getPrice() %></div>
		<form action="cart" >
                <input type="hidden" name="restaurantId" value="<%= m.getRestaurantId() %>">
                <input type="hidden" name="menuId" value="<%= m.getMenuId() %>">
                <input type="hidden" name="quantity" value="1">
                <input type="hidden" name="action" value="add">
                <button type="submit" class="add-btn">ADD TO CART</button>
            </form>
        
    </div>

<%
    }
%>

</div>

</body>
</html>
