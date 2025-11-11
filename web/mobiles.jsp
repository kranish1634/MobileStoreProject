<%@ page import="java.util.*, com.mobilestore.dao.MobileDAO, com.mobilestore.model.Mobile, com.mobilestore.model.User" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>MobiTech Store | Shop</title>

    <!-- ✅ Bootstrap & Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        body {
            background-color: #f8f9fa;
            font-family: 'Segoe UI', sans-serif;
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
        .card {
            border: none;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            transition: transform 0.2s ease-in-out;
        }
        .card:hover {
            transform: translateY(-5px);
        }
        .card img {
            height: 250px;
            object-fit: contain;
            border-bottom: 1px solid #ddd;
        }
        .card-body {
            padding: 15px;
        }
        .specs {
            color: #555;
            font-size: 14px;
            margin-bottom: 10px;
        }
        .btn-add {
            background-color: #198754;
            color: white;
            border: none;
            padding: 8px 15px;
            border-radius: 20px;
            font-weight: 500;
        }
        .btn-add:hover {
            background-color: #157347;
        }
        footer {
            margin-top: 50px;
            background-color: #212529;
            color: #bbb;
            text-align: center;
            padding: 20px;
        }
    </style>
</head>
<body>

<%
    // ✅ Check if user is logged in
    User user = (User) session.getAttribute("user");
%>

<!-- ✅ Navbar -->
<nav class="navbar navbar-expand-lg">
    <div class="container">
        <a class="navbar-brand" href="index.jsp"><i class="bi bi-phone"></i> MobiTech Store</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><a class="nav-link" href="index.jsp"><i class="bi bi-house"></i> Home</a></li>

                <%-- ✅ Smart Cart Link --%>
                <% if (user == null) { %>
                    <li class="nav-item">
                        <a class="nav-link" href="login.jsp?message=Please+login+to+view+your+cart">
                            <i class="bi bi-cart3"></i> Cart
                        </a>
                    </li>
                <% } else { %>
                    <li class="nav-item">
                        <a class="nav-link" href="cart.jsp">
                            <i class="bi bi-cart-check"></i> Cart
                        </a>
                    </li>
                <% } %>

                <li class="nav-item"><a class="nav-link" href="account.jsp"><i class="bi bi-person-circle"></i> Account</a></li>
            </ul>
        </div>
    </div>
</nav>

<!-- ✅ Product Section -->
<div class="container mt-5">
    <h2 class="text-center mb-4"><i class="bi bi-shop"></i> Available Mobiles</h2>

    <%-- ✅ Show cart message if present --%>
    <%
        String message = (String) session.getAttribute("cartMessage");
        if (message != null) {
    %>
        <div class="alert alert-success text-center" role="alert">
            <i class="bi bi-check-circle-fill"></i> <%= message %>
        </div>
    <%
            session.removeAttribute("cartMessage");
        }
    %>

    <div class="row">
        <%
            MobileDAO dao = new MobileDAO();
            List<Mobile> mobiles = dao.getAllMobiles();

            if (mobiles == null || mobiles.isEmpty()) {
        %>
            <div class="col-12 text-center">
                <h4 class="text-danger"><i class="bi bi-exclamation-triangle-fill"></i> No products found in the database!</h4>
            </div>
        <%
            } else {
                for (Mobile m : mobiles) {
        %>
            <div class="col-md-4 mb-4">
                <div class="card">
                    <img src="<%= m.getImageUrl() != null ? m.getImageUrl() : "images/default-phone.png" %>"
                         class="card-img-top"
                         alt="<%= m.getName() %>">
                    <div class="card-body text-center">
                        <h5 class="card-title"><i class="bi bi-phone-fill"></i> <%= m.getName() %></h5>

                        <!-- ✅ Show RAM and Storage -->
                        <p class="specs">
                            <i class="bi bi-memory"></i> <strong>RAM:</strong> <%= m.getRam() %> |
                            <i class="bi bi-hdd"></i> <strong>Storage:</strong> <%= m.getStorage() %>
                        </p>

                        <p class="card-text text-success fw-bold">
                            <i class="bi bi-currency-rupee"></i><%= m.getPrice() %>
                        </p>

                        <!-- ✅ Add to Cart or Redirect to Login -->
                        <% if (user == null) { %>
                            <a href="login.jsp?message=Please+login+to+add+items+to+cart"
                               class="btn btn-add">
                                <i class="bi bi-box-arrow-in-right"></i> Login to Add
                            </a>
                        <% } else { %>
                            <form action="CartServlet" method="post">
                                <input type="hidden" name="id" value="<%= m.getId() %>">
                                <input type="hidden" name="name" value="<%= m.getName() %>">
                                <input type="hidden" name="price" value="<%= m.getPrice() %>">
                                <input type="hidden" name="ram" value="<%= m.getRam() %>">
                                <input type="hidden" name="storage" value="<%= m.getStorage() %>">
                                <button type="submit" class="btn btn-add">
                                    <i class="bi bi-cart-plus"></i> Add to Cart
                                </button>
                            </form>
                        <% } %>
                    </div>
                </div>
            </div>
        <%
                }
            }
        %>
    </div>

    <div class="text-center mt-4">
        <a href="index.jsp" class="btn btn-secondary"><i class="bi bi-arrow-left"></i> Back to Home</a>
    </div>
</div>

<!-- ✅ Footer -->
<footer>
    © 2025 MobiTech Store | Designed by Ankit , Anish & Manish
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
