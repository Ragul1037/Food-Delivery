<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Orders</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            padding: 20px;
        }
        table {
            width: 80%;
            margin: auto;
            border-collapse: collapse;
            background: #fff;
        }
        th, td {
            padding: 12px;
            border: 1px solid #ddd;
            text-align: center;
        }
        th {
            background-color: #333;
            color: #fff;
        }
        h2 {
            text-align: center;
        }
        .back {
            text-align: center;
            margin-top: 20px;
        }
        a {
            text-decoration: none;
            color: #333;
            font-weight: bold;
        }
    </style>
</head>
<body>

<h2>My Orders</h2>

<table>
    <tr>
        <th>Order ID</th>
        <th>Item Name</th>
        <th>Quantity</th>
        <th>Price</th>
        <th>Status</th>
    </tr>

    <!-- Sample static data (replace with DB later) -->
    <tr>
        <td>101</td>
        <td>Burger</td>
        <td>2</td>
        <td>₹200</td>
        <td>Delivered</td>
    </tr>

    <tr>
        <td>102</td>
        <td>Pizza</td>
        <td>1</td>
        <td>₹350</td>
        <td>On the way</td>
    </tr>

</table>

<div class="back">
    <a href="Home.jsp">← Back to Home</a>
</div>

</body>
</html>
