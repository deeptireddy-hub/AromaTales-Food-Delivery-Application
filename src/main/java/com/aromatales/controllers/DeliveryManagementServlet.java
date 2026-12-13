
package com.aromatales.controllers;

import java.io.IOException;
import java.util.List;
import java.util.Map;

import com.aromatales.dao.DeliveryAgentDAO;
import com.aromatales.daoimplementation.DeliveryAgentDAOImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/admin/delivery-management")
public class DeliveryManagementServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private DeliveryAgentDAO deliveryAgentDAO;

    @Override
    public void init() throws ServletException {
        deliveryAgentDAO = new DeliveryAgentDAOImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        List<Map<String, Object>> agents =
                deliveryAgentDAO.getAllDeliveryAgentsWithUserDetails();

        int totalAgents = agents.size();

        int availableAgents =
                deliveryAgentDAO.getDeliveryAgentCountByAvailability(true);

        int unavailableAgents =
                deliveryAgentDAO.getDeliveryAgentCountByAvailability(false);

        request.setAttribute("agents", agents);
        request.setAttribute("totalAgents", totalAgents);
        request.setAttribute("availableAgents", availableAgents);
        request.setAttribute("unavailableAgents", unavailableAgents);

        request.getRequestDispatcher(
                "/super-admin-delivery-management.jsp")
                .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        HttpSession session = request.getSession();

        if ("toggleAvailability".equals(action)) {

            try {
                int deliveryAgentId = Integer.parseInt(
                        request.getParameter("deliveryAgentId"));

                boolean isAvailable = Boolean.parseBoolean(
                        request.getParameter("isAvailable"));

                int result = deliveryAgentDAO.updateAvailability(
                        deliveryAgentId, isAvailable);

                if (result > 0) {
                    session.setAttribute(
                            "message",
                            "Delivery agent availability updated successfully.");
                } else {
                    session.setAttribute(
                            "message",
                            "Unable to update delivery agent availability.");
                }

            } catch (NumberFormatException e) {
                session.setAttribute(
                        "message",
                        "Invalid delivery agent ID.");
            }

        } else {
            session.setAttribute("message", "Invalid action.");
        }

        response.sendRedirect(
                request.getContextPath() + "/admin/delivery-management");
    }
}
