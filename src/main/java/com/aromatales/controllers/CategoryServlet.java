
package com.aromatales.controllers;

import java.io.IOException;
import java.util.List;

import com.aromatales.daoimplementation.MenuItemDAOImpl;
import com.aromatales.daoimplementation.FoodCategoryDAOImpl;
import com.aromatales.model.MenuItem;
import com.aromatales.model.FoodCategory;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/category")
public class CategoryServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String categoryIdParam = req.getParameter("categoryId");

        if (categoryIdParam == null || categoryIdParam.trim().isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/Callrestaurant");
            return;
        }

        try {
            int categoryId = Integer.parseInt(categoryIdParam);

            FoodCategoryDAOImpl categoryDAO = new FoodCategoryDAOImpl();
            FoodCategory selectedCategory =
                    categoryDAO.getCategoryById(categoryId);

            if (selectedCategory == null) {
                resp.sendRedirect(req.getContextPath() + "/Callrestaurant");
                return;
            }

            MenuItemDAOImpl menuItemDAO = new MenuItemDAOImpl();

            List<MenuItem> categoryItems =
                    menuItemDAO.getMenuItemsByCategory(categoryId);

            req.setAttribute("selectedCategory", selectedCategory);
            req.setAttribute("categoryItems", categoryItems);

            RequestDispatcher rd =
                    req.getRequestDispatcher("/category.jsp");

            rd.forward(req, resp);

        } catch (NumberFormatException e) {
            resp.sendRedirect(req.getContextPath() + "/Callrestaurant");
        }
    }
}
