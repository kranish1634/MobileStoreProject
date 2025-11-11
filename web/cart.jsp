<%@ page import="java.util.*, com.mobilestore.model.Mobile" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Your Cart | MobiTech Store</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: #f8f9fa;
            padding: 20px;
        }
        h2 {
            text-align: center;
            margin-bottom: 30px;
            color: #0d6efd;
        }
        table {
            width: 90%;
            margin: auto;
            border-collapse: collapse;
            background-color: #fff;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }
        th, td {
            border: 1px solid #ddd;
            padding: 12px;
            text-align: center;
            vertical-align: middle;
        }
        th {
            background-color: #0d6efd;
            color: white;
        }
        .btn {
            border-radius: 20px;
            font-weight: 500;
            padding: 6px 14px;
        }
        .btn-checkout {
            background-color: #198754;
            color: white;
            border: none;
        }
        .btn-checkout:hover {
            background-color: #157347;
        }
        .btn-back {
            background-color: #6c757d;
            color: white;
        }
        .btn-back:hover {
            background-color: #5a6268;
        }
        .btn-remove {
            background-color: #dc3545;
            color: white;
            border: none;
        }
        .btn-remove:hover {
            background-color: #b02a37;
        }
        .empty-cart {
            text-align: center;
            margin-top: 100px;
            font-size: 1.3rem;
            color: #555;
        }
        footer {
            margin-top: 60px;
            background-color: #212529;
            color: #bbb;
            text-align: center;
            padding: 20px;
        }
    </style>
</head>
<body>

<h2>🛒 Your Shopping Cart</h2>

<%
    List<Mobile> cart = (List<Mobile>) session.getAttribute("cart");

    if (cart == null || cart.isEmpty()) {
%>
    <div class="empty-cart">
        <p>Your cart is empty!</p>
        <a href="mobiles.jsp" class="btn btn-back mt-3">🛍 Continue Shopping</a>
    </div>
<%
    } else {
        double total = 0;
%>

<table class="table table-bordered mt-4">
    <thead>
        <tr>
            <th>Mobile Name</th>
            <th>RAM</th>
            <th>Storage</th>
            <th>Price</th>
            <th>Action</th> <!-- 🗑 New column -->
        </tr>
    </thead>
    <tbody>
    <%
        for (Mobile m : cart) {
            total += m.getPrice();
    %>
        <tr>
            <td><%= m.getName() %></td>
            <td><%= m.getRam() != null ? m.getRam() : "-" %></td>
            <td><%= m.getStorage() != null ? m.getStorage() : "-" %></td>
            <td>₹<%= m.getPrice() %></td>
            <td>
                <form action="RemoveFromCartServlet" method="post" style="display:inline;">
                    <input type="hidden" name="id" value="<%= m.getId() %>">
                    <button type="submit" class="btn btn-remove">Remove</button>
                </form>
            </td>
        </tr>
    <% } %>
        <tr>
            <th colspan="4" class="text-end">Total</th>
            <th>₹<%= total %></th>
        </tr>
    </tbody>
</table>

<div class="text-center mt-4">
    <a href="mobiles.jsp" class="btn btn-back">⬅ Continue Shopping</a>
    <form action="OrderServlet" method="post" style="display:inline;">
    <button type="submit" class="btn btn-checkout">Proceed to Checkout</button>
</form>

</div>

<%
    }
%>

<footer>
    © 2025 MobiTech Store | Designed by Ankit, Anish & Manish
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
