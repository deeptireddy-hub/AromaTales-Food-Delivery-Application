
package com.aromatales.controllers;

import java.io.IOException;
import java.sql.SQLException;

import com.aromatales.daoimplementation.UserDAOImpl;
import com.aromatales.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/edit-profile")
public class EditProfileServlet extends HttpServlet {

    private UserDAOImpl userDAO;

    @Override
    public void init() {
        userDAO = new UserDAOImpl();
    }

    // Display Edit Profile Page
    @Override
    protected void doGet(HttpServletRequest req,
                         HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        int userId = (Integer) session.getAttribute("userId");

        User user = userDAO.getUserById(userId);

        if (user == null) {
            session.invalidate();
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        req.setAttribute("user", user);

        req.getRequestDispatcher("/edit-profile.jsp")
           .forward(req, resp);
    }

    // Update Profile
    @Override
    protected void doPost(HttpServletRequest req,
                          HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");

        HttpSession session = req.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        int userId = (Integer) session.getAttribute("userId");

        String userName = req.getParameter("userName");
        String email = req.getParameter("email");
        String phone = req.getParameter("phone");

        // Check empty fields
        if (userName == null || email == null || phone == null ||
            userName.trim().isEmpty() ||
            email.trim().isEmpty() ||
            phone.trim().isEmpty()) {

            resp.sendRedirect(
                req.getContextPath() + "/edit-profile?error=empty"
            );
            return;
        }

        userName = userName.trim();
        email = email.trim();
        phone = phone.trim();

        // Validate email and phone
        if (!email.matches("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$") ||
            !phone.matches("[0-9]{10}")) {

            resp.sendRedirect(
                req.getContextPath() + "/edit-profile?error=invalid"
            );
            return;
        }

        try {

            // Fetch existing user
            User existingUser = userDAO.getUserById(userId);

            if (existingUser == null) {
                session.invalidate();
                resp.sendRedirect(req.getContextPath() + "/login.jsp");
                return;
            }

            // Check whether email belongs to another user
            User emailUser = userDAO.getUserByEmail(email);

            if (emailUser != null && emailUser.getUserId() != userId) {
                resp.sendRedirect(
                    req.getContextPath() + "/edit-profile?error=email"
                );
                return;
            }

            // Update user details
            existingUser.setUserName(userName);
            existingUser.setEmail(email);
            existingUser.setPhone(phone);

            int result = userDAO.updateUser(existingUser);

            if (result > 0) {

                // Update session username
                session.setAttribute("userName", userName);

                // Redirect to Profile page with success message
                resp.sendRedirect(
                    req.getContextPath() + "/profile?updated=success"
                );

            } else {

                resp.sendRedirect(
                    req.getContextPath() + "/edit-profile?error=failed"
                );
            }

        } catch (RuntimeException e) {

            // Handle duplicate email/phone database constraint
            Throwable cause = e;

            while (cause != null) {

                if (cause instanceof SQLException) {

                    SQLException sqlException = (SQLException) cause;

                    if (sqlException.getErrorCode() == 1062) {

                        resp.sendRedirect(
                            req.getContextPath() + "/edit-profile?error=duplicate"
                        );
                        return;
                    }
                }

                cause = cause.getCause();
            }

            e.printStackTrace();

            resp.sendRedirect(
                req.getContextPath() + "/edit-profile?error=failed"
            );
        }
    }
}
