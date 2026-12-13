
package com.aromatales.controllers;

import java.io.IOException;
import java.util.List;

import com.aromatales.dao.DeliveryAgentDAO;
import com.aromatales.dao.OrderDAO;
import com.aromatales.daoimplementation.DeliveryAgentDAOImpl;
import com.aromatales.daoimplementation.OrderDAOImpl;
import com.aromatales.model.DeliveryAgent;
import com.aromatales.model.Order;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/delivery/dashboard")
public class DeliveryAgentServlet extends HttpServlet {

    private OrderDAO orderDAO;
    private DeliveryAgentDAO deliveryAgentDAO;

    @Override
    public void init() {
        orderDAO = new OrderDAOImpl();
        deliveryAgentDAO = new DeliveryAgentDAOImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
            !"DELIVERY_AGENT".equals(session.getAttribute("role"))) {
            response.sendRedirect(
                request.getContextPath() + "/login.jsp");
            return;
        }

        int userId = (Integer) session.getAttribute("userId");

        DeliveryAgent agent =
            deliveryAgentDAO.getDeliveryAgentByUserId(userId);

        if (agent == null) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN,
                    "Delivery agent profile not found.");
            return;
        }

        List<Order> orders =
            orderDAO.getOrdersByDeliveryAgentId(
                agent.getDeliveryAgentId());

        request.setAttribute("agent", agent);
        request.setAttribute("orders", orders);

        request.getRequestDispatcher(
            "/delivery-dashboard.jsp").forward(request, response);
    }
}
