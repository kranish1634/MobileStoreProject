package com.mobilestore.servlet;

import com.mobilestore.dao.UserDAO;
import com.mobilestore.model.User;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String email = req.getParameter("email");
        String pass = req.getParameter("password");

        UserDAO dao = new UserDAO();
        User u = dao.login(email, pass);

        if (u != null) {
            HttpSession session = req.getSession();
            session.setAttribute("user", u);

            // ✅ Check if user had a redirect page saved
            String redirectPage = (String) session.getAttribute("redirectAfterLogin");
            if (redirectPage != null) {
                session.removeAttribute("redirectAfterLogin"); // clear after use
                res.sendRedirect(redirectPage);
            } else {
                res.sendRedirect("index.jsp");
            }

        } else {
            res.sendRedirect("login.jsp?error=1");
        }
    }
}
