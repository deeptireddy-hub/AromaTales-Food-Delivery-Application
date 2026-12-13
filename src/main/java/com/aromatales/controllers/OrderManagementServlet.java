
package com.aromatales.controllers;

import java.io.IOException;
import java.util.List;
import java.util.Arrays;

import com.aromatales.dao.OrderDAO;
import com.aromatales.dao.DeliveryAgentDAO;
import com.aromatales.daoimplementation.OrderDAOImpl;
import com.aromatales.daoimplementation.DeliveryAgentDAOImpl;
import com.aromatales.model.Order;
import com.aromatales.model.DeliveryAgent;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/admin/order-management")
public class OrderManagementServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private OrderDAO orderDAO;
    private DeliveryAgentDAO deliveryAgentDAO;

    private static final List<String> VALID_STATUSES =
        Arrays.asList(
            "PLACED",
            "CONFIRMED",
            "PREPARING",
            "OUT_FOR_DELIVERY",
            "DELIVERED",
            "CANCELLED"
        );

    @Override
    public void init() {
        orderDAO = new OrderDAOImpl();
        deliveryAgentDAO = new DeliveryAgentDAOImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        List<Order> orders = orderDAO.getAllOrders();
        List<DeliveryAgent> deliveryAgents =
            deliveryAgentDAO.getAvailableDeliveryAgents();

        request.setAttribute("orders", orders);
        request.setAttribute("deliveryAgents", deliveryAgents);

        request.setAttribute("totalOrders", orders.size());

        request.setAttribute(
            "placedOrders",
            orderDAO.getOrderCountByStatus("PLACED")
        );

        request.setAttribute(
            "preparingOrders",
            orderDAO.getOrderCountByStatus("PREPARING")
        );

        request.setAttribute(
            "deliveredOrders",
            orderDAO.getOrderCountByStatus("DELIVERED")
        );

        request.setAttribute(
            "cancelledOrders",
            orderDAO.getOrderCountByStatus("CANCELLED")
        );

        request.getRequestDispatcher(
            "/super-admin-order-management.jsp"
        ).forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("updateStatus".equals(action)) {

            try {
                int orderId = Integer.parseInt(
                    request.getParameter("orderId")
                );

                String orderStatus =
                    request.getParameter("orderStatus");

                if (VALID_STATUSES.contains(orderStatus)) {

                    int result = orderDAO.updateOrderStatus(
                        orderId, orderStatus
                    );

                    request.getSession().setAttribute(
                        "message",
                        result > 0
                            ? "Order status updated successfully!"
                            : "Unable to update order status."
                    );

                } else {
                    request.getSession().setAttribute(
                        "message", "Invalid order status."
                    );
                }

            } catch (NumberFormatException e) {
                request.getSession().setAttribute(
                    "message", "Invalid order ID."
                );
            }

        } else if ("assignAgent".equals(action)) {

            try {
                int orderId = Integer.parseInt(
                    request.getParameter("orderId")
                );

                int deliveryAgentId = Integer.parseInt(
                    request.getParameter("deliveryAgentId")
                );

                boolean agentAvailable = deliveryAgentDAO
                    .getAvailableDeliveryAgents()
                    .stream()
                    .anyMatch(agent ->
                        agent.getDeliveryAgentId() == deliveryAgentId
                    );

                if (!agentAvailable) {
                    request.getSession().setAttribute(
                        "message",
                        "Selected delivery agent is unavailable."
                    );
                } else {
                    int result = orderDAO.assignDeliveryAgent(
                        orderId, deliveryAgentId
                    );

                    request.getSession().setAttribute(
                        "message",
                        result > 0
                            ? "Delivery agent assigned successfully!"
                            : "Unable to assign delivery agent."
                    );
                }

            } catch (NumberFormatException e) {
                request.getSession().setAttribute(
                    "message", "Invalid order or delivery agent ID."
                );
            }
        }

        response.sendRedirect(
            request.getContextPath() + "/admin/order-management"
        );
    }
}
