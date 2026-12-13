
package com.aromatales.controllers;

import java.io.IOException;
import java.util.LinkedHashMap;
import java.util.Map;

import com.aromatales.dao.CartDAO;
import com.aromatales.daoimplementation.CartDAOImpl;
import com.aromatales.daoimplementation.MenuItemDAOImpl;
import com.aromatales.model.CartItem;
import com.aromatales.model.MenuItem;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/add-to-cart")
public class AddToCartServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private MenuItemDAOImpl menuItemDAO;
    private CartDAO cartDAO;

    @Override
    public void init() throws ServletException {
        menuItemDAO = new MenuItemDAOImpl();
        cartDAO = new CartDAOImpl();
    }

    @Override
    protected void doPost(HttpServletRequest req,
                          HttpServletResponse resp)
            throws ServletException, IOException {

        // 1. Read parameters
        int menuItemId;
        int quantity;

        try {
            menuItemId = Integer.parseInt(req.getParameter("menuItemId"));
            quantity = Integer.parseInt(req.getParameter("quantity"));

            if (menuItemId <= 0 || quantity <= 0) {
                resp.sendRedirect(req.getContextPath() + "/Callrestaurant");
                return;
            }

        } catch (NumberFormatException | NullPointerException e) {
            resp.sendRedirect(req.getContextPath() + "/Callrestaurant");
            return;
        }

        // 2. Fetch menu item details
        MenuItem menuItem = menuItemDAO.getMenuItemById(menuItemId);

        if (menuItem == null || !menuItem.isAvailable()) {
            resp.sendRedirect(req.getContextPath() + "/Callrestaurant");
            return;
        }

        int restaurantId = menuItem.getRestaurantId();

        // 3. Get session
        HttpSession session = req.getSession();

        Object userIdObject = session.getAttribute("userId");

        // 4. Logged-in user
        if (userIdObject instanceof Integer) {

            int userId = (Integer) userIdObject;

            int result = cartDAO.addToCart(
                userId,
                menuItemId,
                quantity
            );

            if (result <= 0) {
                resp.sendRedirect(
                    req.getContextPath()
                    + "/menu?restaurantId=" + restaurantId
                    + "&error=addFailed"
                );
                return;
            }

            // Calculate total quantity from database
            int totalCount = 0;

            for (CartItem item : cartDAO.getCartItems(userId)) {
                totalCount += item.getQuantity();
            }

            session.setAttribute("cartCount", totalCount);
        }

        // 5. Guest user
        else {

            @SuppressWarnings("unchecked")
            Map<Integer, Integer> guestCart =
                (Map<Integer, Integer>) session.getAttribute("guestCart");

            if (guestCart == null) {
                guestCart = new LinkedHashMap<>();
            }

            // Get previous restaurant ID
            Object oldRestaurantObject =
                session.getAttribute("guestCartRestaurantId");

            int oldRestaurantId = -1;

            if (oldRestaurantObject instanceof Integer) {
                oldRestaurantId = (Integer) oldRestaurantObject;
            }

            // Clear old cart if restaurant changes
            if (oldRestaurantId != -1
                    && oldRestaurantId != restaurantId) {
                guestCart.clear();
            }

            // Add item or increase existing quantity
            int oldQuantity = guestCart.getOrDefault(menuItemId, 0);

            guestCart.put(menuItemId, oldQuantity + quantity);

            // Save guest cart
            session.setAttribute("guestCart", guestCart);

            session.setAttribute(
                "guestCartRestaurantId",
                restaurantId
            );

            // Calculate guest cart total quantity
            int totalCount = 0;

            for (int itemQuantity : guestCart.values()) {
                totalCount += itemQuantity;
            }

            session.setAttribute("cartCount", totalCount);
        }

        // 6. Redirect to the same restaurant menu
        resp.sendRedirect(
            req.getContextPath()
            + "/menu?restaurantId=" + restaurantId
        );
    }
}
