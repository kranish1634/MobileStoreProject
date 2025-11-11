<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.mobilestore.model.User" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>MobiTech Store | Home</title>

    <!-- ✅ Bootstrap + Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: #f8f9fa;
        }
        .navbar {
            background-color: #0d6efd;
        }
        .navbar-brand, .nav-link {
            color: #fff !important;
            font-weight: 500;
        }
        .nav-link:hover {
            color: #ffeb3b !important;
        }
        .hero {
            background: linear-gradient(to right, #007bff, #6610f2);
            color: white;
            padding: 100px 20px;
            text-align: center;
            border-radius: 0 0 20px 20px;
        }
        .hero h1 {
            font-size: 3rem;
            font-weight: 700;
        }
        .hero p {
            font-size: 1.25rem;
        }
        .btn-shop {
            background-color: #ffc107;
            color: #000;
            font-weight: 600;
            padding: 10px 20px;
            border-radius: 25px;
            text-decoration: none;
        }
        .btn-shop:hover {
            background-color: #ffca2c;
        }
        .features {
            padding: 60px 0;
        }
        .feature-card {
            background: #fff;
            border-radius: 10px;
            padding: 30px;
            text-align: center;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
            transition: transform 0.3s ease;
        }
        .feature-card:hover {
            transform: translateY(-5px);
        }
        .feature-card i {
            font-size: 3rem;
            color: #0d6efd;
            margin-bottom: 15px;
        }
        .feature-card h5 {
            margin-top: 10px;
            font-weight: 600;
        }
        footer {
            margin-top: 50px;
            padding: 20px;
            background-color: #212529;
            color: #bbb;
            text-align: center;
        }
    </style>
</head>
<body>

    <!-- ✅ Navigation Bar -->
    <nav class="navbar navbar-expand-lg">
        <div class="container">
            <a class="navbar-brand" href="index.jsp"><i class="bi bi-phone"></i> MobiTech Store</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>

            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item"><a class="nav-link" href="mobiles.jsp"><i class="bi bi-shop"></i> Shop</a></li>

                    <%-- ✅ Smart Cart Link --%>
                    <%
                        User user = (User) session.getAttribute("user");
                        if (user == null) {
                    %>
                        <li class="nav-item">
                            <a class="nav-link" href="login.jsp?message=Please+login+to+view+your+cart"><i class="bi bi-cart"></i> View Cart</a>
                        </li>
                    <%
                        } else {
                    %>
                        <li class="nav-item"><a class="nav-link" href="cart.jsp"><i class="bi bi-cart-check"></i> View Cart</a></li>
                    <%
                        }
                    %>

                    <%-- ✅ Dynamic Auth Section --%>
                    <%
                        if (user == null) {
                    %>
                        <li class="nav-item"><a class="nav-link" href="login.jsp"><i class="bi bi-box-arrow-in-right"></i> Login</a></li>
                        <li class="nav-item"><a class="nav-link" href="register.jsp"><i class="bi bi-person-plus"></i> Register</a></li>
                    <%
                        } else {
                    %>
                        <li class="nav-item"><a class="nav-link" href="account.jsp"><i class="bi bi-person-circle"></i> <%= user.getName() %></a></li>
                        <li class="nav-item">
                            <form action="LogoutServlet" method="post" style="display:inline;">
                                <button type="submit" class="btn btn-link nav-link" style="color:white; text-decoration:none;">
                                    <i class="bi bi-box-arrow-right"></i> Logout
                                </button>
                            </form>
                        </li>
                    <%
                        }
                    %>
                </ul>
            </div>
        </div>
    </nav>

    <!-- ✅ Hero Section -->
    <section class="hero">
        <% if (user != null) { %>
            <h1>Welcome back, <%= user.getName() %>! 👋</h1>
            <p>Continue exploring the latest smartphones curated just for you.</p>
            <a href="mobiles.jsp" class="btn btn-shop mt-3"><i class="bi bi-bag"></i> Shop Now</a>
        <% } else { %>
            <h1>Welcome to MobiTech Store</h1>
            <p>Your one-stop shop for the latest smartphones at unbeatable prices!</p>
            <a href="login.jsp" class="btn btn-shop mt-3"><i class="bi bi-box-arrow-in-right"></i> Login to Start Shopping</a>
        <% } %>
    </section>

    <!-- ✅ Features Section -->
    <section class="features container">
        <div class="row text-center">
            <div class="col-md-4 mb-4">
                <div class="feature-card">
                    <i class="bi bi-device-hdd"></i>
                    <h5>Latest Smartphones</h5>
                    <p>Explore top brands like Apple, Samsung, and OnePlus.</p>
                </div>
            </div>
            <div class="col-md-4 mb-4">
                <div class="feature-card">
                    <i class="bi bi-lightning-charge-fill"></i>
                    <h5>Fast Delivery</h5>
                    <p>We deliver your favorite mobiles safely and quickly.</p>
                </div>
            </div>
            <div class="col-md-4 mb-4">
                <div class="feature-card">
                    <i class="bi bi-credit-card-2-front-fill"></i>
                    <h5>Secure Payment</h5>
                    <p>100% secure payment gateway with refund protection.</p>
                </div>
            </div>
        </div>
    </section>

    <!-- ✅ Footer -->
    <footer>
        © 2025 MobiTech Store | Designed by Ankit, Anish & Manish
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
