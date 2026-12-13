
package com.aromatales.controllers;

import java.io.IOException;
import java.util.List;

import com.aromatales.dao.RestaurantDAO;
import com.aromatales.daoimplementation.RestaurantDAOImpl;
import com.aromatales.model.Restaurant;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/admin/restaurant-management")
public class RestaurantManagementServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private RestaurantDAO restaurantDAO;

    @Override
    public void init() {
        restaurantDAO = new RestaurantDAOImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        List<Restaurant> restaurants =
                restaurantDAO.getAllRestaurants();

        request.setAttribute("restaurants", restaurants);

        request.getRequestDispatcher(
                "/super-admin-restaurant-management.jsp"
        ).forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        try {

            if ("add".equals(action)) {

                Restaurant restaurant = new Restaurant();

                restaurant.setRestaurantName(
                        request.getParameter("restaurantName"));

                restaurant.setCuisineType(
                        request.getParameter("cuisineType"));

                restaurant.setDeliveryTime(
                        request.getParameter("deliveryTime"));

                restaurant.setAddress(
                        request.getParameter("address"));

                restaurant.setCity(
                        request.getParameter("city"));

                restaurant.setRating(0.0);

                restaurant.setActive(true);

                restaurant.setRestaurantImage(
                        request.getParameter("restaurantImage"));

                int result = restaurantDAO.addRestaurant(restaurant);

                request.getSession().setAttribute(
                        "message",
                        result > 0
                                ? "Restaurant added successfully!"
                                : "Unable to add restaurant."
                );

            } else if ("update".equals(action)) {

                int restaurantId = Integer.parseInt(
                        request.getParameter("restaurantId"));

                Restaurant restaurant = new Restaurant();

                restaurant.setRestaurantId(restaurantId);

                restaurant.setRestaurantName(
                        request.getParameter("restaurantName"));

                restaurant.setCuisineType(
                        request.getParameter("cuisineType"));

                restaurant.setDeliveryTime(
                        request.getParameter("deliveryTime"));

                restaurant.setAddress(
                        request.getParameter("address"));

                restaurant.setCity(
                        request.getParameter("city"));

                restaurant.setRating(Double.parseDouble(
                        request.getParameter("rating")));

                restaurant.setActive(
                        Boolean.parseBoolean(
                                request.getParameter("isActive")));

                restaurant.setRestaurantImage(
                        request.getParameter("restaurantImage"));

                int result = restaurantDAO.updateRestaurant(restaurant);

                request.getSession().setAttribute(
                        "message",
                        result > 0
                                ? "Restaurant updated successfully!"
                                : "Unable to update restaurant."
                );

            } else if ("toggleStatus".equals(action)) {

                int restaurantId = Integer.parseInt(
                        request.getParameter("restaurantId"));

                boolean active = Boolean.parseBoolean(
                        request.getParameter("active"));

                int result = restaurantDAO.updateRestaurantStatus(
                        restaurantId, active);

                request.getSession().setAttribute(
                        "message",
                        result > 0
                                ? "Restaurant status updated successfully!"
                                : "Unable to update restaurant status."
                );

            }

        } catch (NumberFormatException e) {

            request.getSession().setAttribute(
                    "message", "Invalid restaurant details."
            );

        }

        response.sendRedirect(
                request.getContextPath() + "/admin/restaurant-management"
        );
    }
}
