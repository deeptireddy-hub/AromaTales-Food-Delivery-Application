
package com.aromatales.controllers;

import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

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

@WebServlet("/order-history")
public class OrderHistoryServlet extends HttpServlet {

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

        String contextPath = request.getContextPath();
        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect(contextPath + "/login");
            return;
        }

        try {
            int userId = (Integer) session.getAttribute("userId");

            List<Order> orders = orderDAO.getOrdersByUserId(userId);

            Map<Integer, Payment> paymentMap = new HashMap<>();
            Map<Integer, List<OrderItem>> orderItemsMap = new HashMap<>();

            for (Order order : orders) {

                int orderId = order.getOrderId();

                Payment payment =
                    paymentDAO.getPaymentByOrderId(orderId);

                if (payment != null) {
                    paymentMap.put(orderId, payment);
                }

                List<OrderItem> items =
                    orderDAO.getOrderItemsByOrderId(orderId);

                orderItemsMap.put(orderId, items);
            }

            request.setAttribute("orders", orders);
            request.setAttribute("paymentMap", paymentMap);
            request.setAttribute("orderItemsMap", orderItemsMap);

            request.getRequestDispatcher("/order-history.jsp")
                   .forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();

            request.setAttribute("errorMessage",
                "Unable to load your order history. Please try again.");

            request.getRequestDispatcher("/order-history.jsp")
                   .forward(request, response);
        }
    }
}
