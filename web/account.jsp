<%@ page import="com.mobilestore.model.User" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page session="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Account | MobiTech Store</title>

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
        .account-container {
            background-color: #fff;
            border-radius: 15px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            padding: 40px;
            margin: 80px auto;
            max-width: 600px;
            text-align: center;
        }
        .account-container h2 {
            color: #0d6efd;
            font-weight: 700;
        }
        .account-details {
            margin-top: 30px;
            text-align: left;
            font-size: 1.1rem;
        }
        .logout-btn {
            background-color: #dc3545;
            color: white;
            border: none;
            border-radius: 25px;
            padding: 10px 25px;
            margin-top: 30px;
            font-weight: 600;
            transition: background 0.3s;
        }
        .logout-btn:hover {
            background-color: #c82333;
        }
        footer {
            margin-top: 80px;
            padding: 20px;
            background-color: #212529;
            color: #bbb;
            text-align: center;
        }
    </style>
</head>
<body>

    <!-- ✅ Navbar with icons -->
    <nav class="navbar navbar-expand-lg">
        <div class="container">
            <a class="navbar-brand" href="index.jsp"><i class="bi bi-phone"></i> MobiTech Store</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item"><a class="nav-link" href="index.jsp"><i class="bi bi-house"></i> Home</a></li>
                    <li class="nav-item"><a class="nav-link" href="mobiles.jsp"><i class="bi bi-shop"></i> Shop</a></li>
                    <li class="nav-item"><a class="nav-link" href="cart.jsp"><i class="bi bi-cart3"></i> Cart</a></li>
                    <li class="nav-item"><a class="nav-link active" href="account.jsp"><i class="bi bi-person-circle"></i> Account</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- ✅ Account Section -->
    <div class="account-container">
        <h2><i class="bi bi-person-badge"></i> My Account</h2>

        <%
            User user = (User) session.getAttribute("user");

            if (user == null) {
        %>
            <p class="text-danger mt-3">
                You are not logged in! Please <a href="login.jsp">login here</a>.
            </p>
        <%
            } else {
        %>
            <div class="account-details">
                <p><strong>Full Name:</strong> <%= user.getName() %></p>
                <p><strong>Email Address:</strong> <%= user.getEmail() %></p>
            </div>

            <form action="LogoutServlet" method="post">
                <button type="submit" class="logout-btn">
                    <i class="bi bi-box-arrow-right"></i> Logout
                </button>
            </form>
        <%
            }
        %>
    </div>

    <!-- ✅ Footer -->
    <footer>
        © 2025 MobiTech Store | Designed by Ankit, Anish & Manish
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
