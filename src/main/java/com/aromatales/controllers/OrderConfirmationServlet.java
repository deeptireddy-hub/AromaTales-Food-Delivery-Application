
package com.aromatales.controllers;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.aromatales.dao.OrderDAO;
import com.aromatales.dao.PaymentDAO;

import com.aromatales.daoimplementation.OrderDAOImpl;
import com.aromatales.daoimplementation.PaymentDAOImpl;

import com.aromatales.model.Order;
import com.aromatales.model.OrderItem;
import com.aromatales.model.Payment;

@WebServlet("/order-confirmation")
public class OrderConfirmationServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private OrderDAO orderDAO;
    private PaymentDAO paymentDAO;

    @Override
    public void init() throws ServletException {
        orderDAO = new OrderDAOImpl();
        paymentDAO = new PaymentDAOImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        String contextPath = request.getContextPath();

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect(contextPath + "/login");
            return;
        }

        try {

            int userId = (Integer) session.getAttribute("userId");

            String orderIdParam = request.getParameter("orderId");

            if (orderIdParam == null || orderIdParam.trim().isEmpty()) {
                response.sendRedirect(contextPath + "/Callrestaurant");
                return;
            }

            int orderId = Integer.parseInt(orderIdParam);

            // 1. Retrieve order

            Order order = orderDAO.getOrderById(orderId);

            // 2. Ensure order belongs to logged-in customer

            if (order == null || order.getUserId() != userId) {
                response.sendRedirect(contextPath + "/Callrestaurant");
                return;
            }

            // 3. Retrieve payment

            Payment payment = paymentDAO.getPaymentByOrderId(orderId);

            if (payment == null) {
                response.sendRedirect(contextPath + "/Callrestaurant");
                return;
            }

            // 4. Validate online payment or COD payment

            boolean isCOD =
                    "COD".equalsIgnoreCase(payment.getPaymentMethod())
                    && "PENDING".equalsIgnoreCase(payment.getPaymentStatus())
                    && "PLACED".equalsIgnoreCase(order.getOrderStatus());

            boolean isOnlinePayment =
                    !"COD".equalsIgnoreCase(payment.getPaymentMethod())
                    && "SUCCESS".equalsIgnoreCase(payment.getPaymentStatus())
                    && "CONFIRMED".equalsIgnoreCase(order.getOrderStatus());

            if (!isCOD && !isOnlinePayment) {
                response.sendRedirect(contextPath + "/Callrestaurant");
                return;
            }

            // 5. Retrieve order items

            List<OrderItem> orderItems =
                    orderDAO.getOrderItemsByOrderId(orderId);

            // 6. Send details to JSP

            request.setAttribute("order", order);
            request.setAttribute("orderItems", orderItems);
            request.setAttribute("payment", payment);

            request.getRequestDispatcher("/order-confirmation.jsp")
                   .forward(request, response);

        } catch (NumberFormatException e) {

            response.sendRedirect(contextPath + "/Callrestaurant");

        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect(contextPath + "/Callrestaurant");
        }
    }
}
