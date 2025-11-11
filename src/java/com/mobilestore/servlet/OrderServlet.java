package com.mobilestore.servlet;

import com.mobilestore.model.Mobile;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.*;

@WebServlet("/OrderServlet")
public class OrderServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session != null) {
            // Retrieve cart
            List<Mobile> cart = (List<Mobile>) session.getAttribute("cart");

            if (cart != null && !cart.isEmpty()) {
                // ✅ You can save order to DB here (future enhancement)
                // For now, just clear the cart
                session.removeAttribute("cart");

                // Add confirmation message
                session.setAttribute("orderMessage", "✅ Your order has been placed successfully!");
            }
        }

        // Redirect to checkout (confirmation) page
        response.sendRedirect("checkout.jsp");
    }
}
