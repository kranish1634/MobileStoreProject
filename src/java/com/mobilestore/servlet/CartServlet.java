package com.mobilestore.servlet;

import com.mobilestore.model.Mobile;
import com.mobilestore.model.User;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.*;

@WebServlet("/CartServlet")
public class CartServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        // ✅ Step 1: Check if user is logged in
        User user = (User) session.getAttribute("user");
        if (user == null) {
            response.sendRedirect("login.jsp?message=Please+login+to+add+items+to+cart");
            return;
        }

        // ✅ Step 2: Get product details
        int id = Integer.parseInt(request.getParameter("id"));
        String name = request.getParameter("name");
        double price = Double.parseDouble(request.getParameter("price"));
        String ram = request.getParameter("ram");
        String storage = request.getParameter("storage");

        // Create Mobile object
        Mobile mobile = new Mobile();
        mobile.setId(id);
        mobile.setName(name);
        mobile.setPrice(price);
        mobile.setRam(ram);
        mobile.setStorage(storage);

        // ✅ Step 3: Get or create cart
        List<Mobile> cart = (List<Mobile>) session.getAttribute("cart");
        if (cart == null) {
            cart = new ArrayList<>();
        }

        // ✅ Step 4: Add item to cart
        cart.add(mobile);
        session.setAttribute("cart", cart);

        // ✅ Step 5: Stay on shop page with success message
        session.setAttribute("cartMessage", "✅ " + name + " added to your cart!");
        response.sendRedirect("mobiles.jsp");
    }
}
