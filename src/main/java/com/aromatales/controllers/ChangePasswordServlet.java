
package com.aromatales.controllers;

import java.io.IOException;

import com.aromatales.dao.UserDAO;
import com.aromatales.daoimplementation.UserDAOImpl;
import com.aromatales.utility.PasswordUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/change-password")
public class ChangePasswordServlet extends HttpServlet {

    private UserDAO userDAO;

    @Override
    public void init() {
        userDAO = new UserDAOImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        request.getRequestDispatcher("/change-password.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        int userId = (Integer) session.getAttribute("userId");

        String currentPassword = request.getParameter("currentPassword");
        String newPassword = request.getParameter("newPassword");
        String confirmPassword = request.getParameter("confirmPassword");

        if (currentPassword == null || newPassword == null ||
            confirmPassword == null ||
            currentPassword.isBlank() || newPassword.isBlank() ||
            confirmPassword.isBlank()) {

            request.setAttribute("error", "Please fill in all fields.");
            request.getRequestDispatcher("/change-password.jsp")
                   .forward(request, response);
            return;
        }

        if (newPassword.length() < 8) {
            request.setAttribute("error",
                    "New password must contain at least 8 characters.");
            request.getRequestDispatcher("/change-password.jsp")
                   .forward(request, response);
            return;
        }

        if (!newPassword.equals(confirmPassword)) {
            request.setAttribute("error",
                    "New password and confirm password do not match.");
            request.getRequestDispatcher("/change-password.jsp")
                   .forward(request, response);
            return;
        }

        String storedPassword = userDAO.getPasswordByUserId(userId);

        if (storedPassword == null ||
            !PasswordUtil.checkPassword(currentPassword, storedPassword)) {

            request.setAttribute("error", "Current password is incorrect.");
            request.getRequestDispatcher("/change-password.jsp")
                   .forward(request, response);
            return;
        }

        if (PasswordUtil.checkPassword(newPassword, storedPassword)) {
            request.setAttribute("error",
                    "New password must be different from current password.");
            request.getRequestDispatcher("/change-password.jsp")
                   .forward(request, response);
            return;
        }

        String hashedPassword = PasswordUtil.hashPassword(newPassword);

        boolean updated = userDAO.updatePassword(userId, hashedPassword);

        if (updated) {

            // Redirect to Profile page after successful password update
            response.sendRedirect(request.getContextPath()
                    + "/profile?passwordChanged=success");

        } else {

            request.setAttribute("error",
                    "Unable to update password. Please try again.");

            request.getRequestDispatcher("/change-password.jsp")
                   .forward(request, response);
        }
    }
}
