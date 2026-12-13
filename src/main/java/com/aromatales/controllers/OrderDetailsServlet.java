
package com.aromatales.controllers;

import java.io.IOException;
import java.util.List;

import com.aromatales.dao.OrderDAO;
import com.aromatales.dao.PaymentDAO;

import com.aromatales.daoimplementation.OrderDAOImpl;
import com.aromatales.daoimplementation.PaymentDAOImpl;

import com.aromatales.model.Order;
import com.aromatales.model.OrderItem;
import com.aromatales.model.Payment;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/order-details")
public class OrderDetailsServlet extends HttpServlet {

    private OrderDAO orderDAO;
    private PaymentDAO paymentDAO;

    @Override
    public void init() {

        orderDAO = new OrderDAOImpl();
        paymentDAO = new PaymentDAOImpl();
    }
    
    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        // Check login
        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {

            response.sendRedirect(
                request.getContextPath() + "/login.jsp"
            );
            return;
        }

        int userId = (Integer) session.getAttribute("userId");

        try {

            // Get order ID from URL
            String orderIdParam = request.getParameter("orderId");

            if (orderIdParam == null || orderIdParam.trim().isEmpty()) {

                response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST
                );
                return;
            }

            int orderId = Integer.parseInt(orderIdParam);

            // Fetch selected order
            Order order = orderDAO.getOrderById(orderId);

            // Check whether this order belongs to logged-in user
            if (order == null || order.getUserId() != userId) {

                response.sendError(
                    HttpServletResponse.SC_NOT_FOUND
                );
                return;
            }

            // Fetch items belonging to this order
            List<OrderItem> items =
                orderDAO.getOrderItemsByOrderId(orderId);

            // Fetch payment belonging to this order
            Payment payment =
                paymentDAO.getPaymentByOrderId(orderId);

            // Send data to JSP
            request.setAttribute("order", order);
            request.setAttribute("items", items);
            request.setAttribute("payment", payment);

            // Forward to order details page
            request.getRequestDispatcher("/order-details.jsp")
                   .forward(request, response);

        } catch (NumberFormatException e) {

            response.sendError(
                HttpServletResponse.SC_BAD_REQUEST
            );
        }
    }
}
