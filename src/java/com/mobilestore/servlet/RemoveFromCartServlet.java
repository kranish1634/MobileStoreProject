package com.mobilestore.servlet;

import com.mobilestore.model.Mobile;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.*;

@WebServlet("/RemoveFromCartServlet")
public class RemoveFromCartServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));  // ID of item to remove
        HttpSession session = request.getSession(false);

        if (session != null) {
            List<Mobile> cart = (List<Mobile>) session.getAttribute("cart");

            if (cart != null && !cart.isEmpty()) {
                // ✅ Remove only ONE occurrence (not all)
                for (Iterator<Mobile> iterator = cart.iterator(); iterator.hasNext();) {
                    Mobile m = iterator.next();
                    if (m.getId() == id) {
                        iterator.remove(); // removes only the first match
                        break; // stop after removing one item
                    }
                }
                session.setAttribute("cart", cart);
            }
        }

        // Redirect back to cart.jsp
        response.sendRedirect("cart.jsp");
    }
}
