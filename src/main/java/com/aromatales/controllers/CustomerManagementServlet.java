
package com.aromatales.controllers;

import java.io.IOException;
import java.util.List;

import com.aromatales.dao.UserDAO;
import com.aromatales.daoimplementation.UserDAOImpl;
import com.aromatales.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/admin/customer-management")
public class CustomerManagementServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private UserDAO userDAO;

    @Override
    public void init() {
        userDAO = new UserDAOImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        List<User> customers = userDAO.getUsers();

        request.setAttribute("customers", customers);

        request.getRequestDispatcher(
                "/super-admin-customer-management.jsp"
        ).forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        try {

            if ("update".equals(action)) {

                int userId = Integer.parseInt(
                        request.getParameter("userId"));

                User user = new User();

                user.setUserId(userId);
                user.setUserName(request.getParameter("userName"));
                user.setEmail(request.getParameter("email"));
                user.setPhone(request.getParameter("phone"));

                int result = userDAO.updateUser(user);

                request.getSession().setAttribute(
                        "message",
                        result > 0
                                ? "Customer updated successfully!"
                                : "Unable to update customer."
                );

            } else if ("toggleStatus".equals(action)) {

                int userId = Integer.parseInt(
                        request.getParameter("userId"));

                boolean active = Boolean.parseBoolean(
                        request.getParameter("active"));

                int result = userDAO.updateUserStatus(userId, active);

                request.getSession().setAttribute(
                        "message",
                        result > 0
                                ? "Customer status updated successfully!"
                                : "Unable to update customer status."
                );
            }

        } catch (NumberFormatException e) {

            request.getSession().setAttribute(
                    "message", "Invalid customer details."
            );
        }

        response.sendRedirect(
                request.getContextPath() + "/admin/customer-management"
        );
    }
}
