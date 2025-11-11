package com.mobilestore.servlet;

import com.mobilestore.dao.MobileDAO;
import com.mobilestore.model.Mobile;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import java.io.IOException;
import java.util.*;

@WebServlet("/addToCart")
public class AddToCartServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id")); // product id
        MobileDAO dao = new MobileDAO();
        List<Mobile> mobiles = dao.getAllMobiles();
        Mobile selectedMobile = null;

        // find the selected mobile
        for (Mobile m : mobiles) {
            if (m.getId() == id) {
                selectedMobile = m;
                break;
            }
        }

        if (selectedMobile != null) {
            HttpSession session = request.getSession();
            List<Mobile> cart = (List<Mobile>) session.getAttribute("cart");

            if (cart == null) {
                cart = new ArrayList<>();
            }

            cart.add(selectedMobile);
            session.setAttribute("cart", cart);
        }

        // redirect back to shop page
        response.sendRedirect("mobiles.jsp");
    }
}
