package com.aromatales.controllers;

import java.io.IOException;
import java.util.List;

import com.aromatales.daoimplementation.RestaurantDAOImpl;
import com.aromatales.daoimplementation.FoodCategoryDAOImpl;
import com.aromatales.daoimplementation.MenuItemDAOImpl;

import com.aromatales.model.Restaurant;
import com.aromatales.model.FoodCategory;
import com.aromatales.model.MenuItem;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(urlPatterns = {"/Callrestaurant", "/search"})
public class RestaurantServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // DAO objects
        RestaurantDAOImpl restaurantDAOImpl = new RestaurantDAOImpl();
        FoodCategoryDAOImpl foodCategoryDAOImpl = new FoodCategoryDAOImpl();
        MenuItemDAOImpl menuItemDAOImpl = new MenuItemDAOImpl();

        // Fetch active food categories
        List<FoodCategory> allCategories =
                foodCategoryDAOImpl.getActiveCategories();

        req.setAttribute("allCategories", allCategories);

        // Get search keyword
        String keyword = req.getParameter("q");

        if (keyword != null && !keyword.trim().isEmpty()) {

            keyword = keyword.trim();

            // Search restaurants by name
            List<Restaurant> searchRestaurants =
                    restaurantDAOImpl.searchActiveRestaurants(keyword);

            // Search available food items by name
            List<MenuItem> searchMenuItems =
                    menuItemDAOImpl.searchAvailableMenuItems(keyword);

            // Send search results to JSP
            req.setAttribute("searchRestaurants", searchRestaurants);
            req.setAttribute("searchMenuItems", searchMenuItems);
            req.setAttribute("searchKeyword", keyword);
            req.setAttribute("searchMode", true);

        } else {

            // Normal homepage: fetch all restaurants
            List<Restaurant> allRestaurants =
                    restaurantDAOImpl.getAllRestaurants();

            req.setAttribute("allRestaurants", allRestaurants);
            req.setAttribute("searchMode", false);
        }

        // Forward to restaurant.jsp
        RequestDispatcher rd =
                req.getRequestDispatcher("/restaurant.jsp");

        rd.forward(req, resp);
    }
}