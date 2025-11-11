<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Order Confirmation | MobiTech Store</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: #f8f9fa;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        .confirmation-box {
            background-color: #fff;
            border-radius: 15px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            padding: 40px;
            text-align: center;
            width: 400px;
        }
        .confirmation-box h2 {
            color: #198754;
            margin-bottom: 20px;
        }
        .btn-shop {
            background-color: #0d6efd;
            color: white;
            border-radius: 25px;
            padding: 10px 20px;
            text-decoration: none;
            font-weight: 500;
        }
        .btn-shop:hover {
            background-color: #0b5ed7;
        }
    </style>
</head>
<body>

<div class="confirmation-box">
    <h2>✅ Order Placed Successfully!</h2>

    <%
        String message = (String) session.getAttribute("orderMessage");
        if (message != null) {
    %>
        <p><%= message %></p>
    <%
            session.removeAttribute("orderMessage");
        } else {
    %>
        <p>Your order has been placed successfully!</p>
    <%
        }
    %>

    <a href="mobiles.jsp" class="btn-shop mt-3">Continue Shopping</a>
</div>

</body>
</html>
