
package com.aromatales.controllers;

import java.io.IOException;

import com.aromatales.daoimplementation.UserDAOImpl;
import com.aromatales.model.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/profile")
public class ProfileServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req,
                         HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        // Check whether the user is logged in
        if (session == null || session.getAttribute("userId") == null) {
            resp.sendRedirect(
                req.getContextPath() + "/login.jsp"
            );
            return;
        }

        // Get logged-in user's ID
        int userId = (Integer) session.getAttribute("userId");

        // Fetch user details from database
        UserDAOImpl userDAO = new UserDAOImpl();
        User user = userDAO.getUserById(userId);

        if (user == null) {
            session.invalidate();
            resp.sendRedirect(
                req.getContextPath() + "/login.jsp"
            );
            return;
        }

        // Send user details to JSP
        req.setAttribute("user", user);

        RequestDispatcher rd =
            req.getRequestDispatcher("/profile.jsp");

        rd.forward(req, resp);
    }
}
