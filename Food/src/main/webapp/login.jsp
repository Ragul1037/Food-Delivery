<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Login</title>

<style>
*{margin:0;padding:0;box-sizing:border-box;font-family:"Poppins",sans-serif;}

body{
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
   background: #ffffff;
background: linear-gradient(90deg, rgba(255, 255, 255, 1) 0%, rgba(189, 187, 187, 1) 50%, rgba(255, 255, 255, 1) 100%);
    background-size:300% 300%;
    animation:bgFlow 12s infinite alternate;
}

@keyframes bgFlow{from{background-position:0% 50%;}to{background-position:100% 50%;}}

.container{
    width:380px;
   background: #f7e4e4;
background: radial-gradient(circle, rgba(247, 228, 228, 1) 0%, rgba(227, 212, 172, 1) 100%);
    backdrop-filter:blur(10px);
    padding:35px 30px;
    border-radius:14px;
    color:white;
    box-shadow:0 0 20px rgba(0,0,0,0.5);
    animation:fadeIn .8s ease;
    
}
@keyframes fadeIn{from{opacity:0;transform:translateY(30px);}to{opacity:1;transform:translateY(0);} }

.container h2{
    text-align:center;
    font-size:26px;
    margin-bottom:25px;
    letter-spacing:1px;
   color: orange;
}

input{
    width:100%;
    padding:12px;
    border:none;
    outline:none;
    background:rgba(255,255,255,0.18);
    color:white;
    border-radius:8px;
    margin-top:12px;
    transition:.3s;
    color: black;
}
input:hover,input:focus{background:rgba(255,255,255,0.28);}

button{
    width:100%;
    margin-top:22px;
    padding:12px;
    border:none;
    border-radius:8px;
    cursor:pointer;
    background:#22c55e;
    color:#022c22;
    font-weight:600;
    font-size:15px;
    transition:.3s;
}
button:hover{
    transform:scale(1.04);
    box-shadow:0 0 15px #22c55e;
    background-color: orange;
}

p{text-align:center;margin-top:14px;font-size:14px;color:black;}
a{color:#60a5fa;text-decoration:none;}
a:hover{color:orange;text-shadow:0 0 8px #93c5fd;}
</style>

</head>
<body>

<div class="container">
    <h2>Login</h2>
    <form action="LoginServlet" method="post">
        <input type="email" name="email" placeholder="Enter Email" required>
        <input type="password" name="password" placeholder="Enter Password" required>
        <button type="submit">Login</button>
    </form>

    <p>Don't have an account? <a href="register.jsp">Register</a></p>
</div>

</body>
</html>
