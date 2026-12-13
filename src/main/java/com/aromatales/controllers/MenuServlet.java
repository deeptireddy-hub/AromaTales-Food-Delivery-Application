
package com.aromatales.controllers;

import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.aromatales.dao.CartDAO;
import com.aromatales.daoimplementation.CartDAOImpl;
import com.aromatales.daoimplementation.MenuItemDAOImpl;
import com.aromatales.model.CartItem;
import com.aromatales.model.MenuItem;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/menu")
public class MenuServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private MenuItemDAOImpl menuItemDAOImpl;
    private CartDAO cartDAO;

    @Override
    public void init() throws ServletException {
        menuItemDAOImpl = new MenuItemDAOImpl();
        cartDAO = new CartDAOImpl();
    }

    @Override
    protected void doGet(HttpServletRequest req,
                         HttpServletResponse resp)
            throws ServletException, IOException {

        // 1. Get restaurant ID
        String restaurantIdParam = req.getParameter("restaurantId");

        if (restaurantIdParam == null
                || restaurantIdParam.trim().isEmpty()) {

            resp.sendRedirect(req.getContextPath() + "/Callrestaurant");
            return;
        }

        int restaurantId;

        try {
            restaurantId = Integer.parseInt(restaurantIdParam);

            if (restaurantId <= 0) {
                resp.sendRedirect(req.getContextPath() + "/Callrestaurant");
                return;
            }

        } catch (NumberFormatException e) {
            resp.sendRedirect(req.getContextPath() + "/Callrestaurant");
            return;
        }

        // 2. Load selected restaurant menu items
        List<MenuItem> menuItemsByRestaurant =
                menuItemDAOImpl.getMenuItemsByRestaurant(restaurantId);

        req.setAttribute("menuItemsByRestaurant", menuItemsByRestaurant);
        req.setAttribute("restaurantId", restaurantId);
        
     // Menu item selected from home page search
        String highlightItemParam = req.getParameter("highlightItem");

        if (highlightItemParam != null && !highlightItemParam.trim().isEmpty()) {
            try {
                int highlightItemId = Integer.parseInt(highlightItemParam);

                if (highlightItemId > 0) {
                    req.setAttribute("highlightItem", highlightItemId);
                }
            } catch (NumberFormatException e) {
                // Ignore invalid highlight item ID
            }
        }
        
        // 3. Prepare cart quantities
        Map<Integer, Integer> cartQuantities = new HashMap<>();

        HttpSession session = req.getSession(false);

        if (session != null) {

            Object userIdObject = session.getAttribute("userId");

            // Logged-in user
            if (userIdObject instanceof Integer) {

                int userId = (Integer) userIdObject;

                List<CartItem> cartItems =
                        cartDAO.getCartItems(userId);

                if (cartItems != null) {

                    for (CartItem item : cartItems) {

                        if (item != null
                                && item.getMenuItemId() > 0
                                && item.getQuantity() > 0) {

                            cartQuantities.put(
                                item.getMenuItemId(),
                                item.getQuantity()
                            );
                        }
                    }
                }
            }

            // Guest user
            else {

                @SuppressWarnings("unchecked")
                Map<Integer, Integer> guestCart =
                    (Map<Integer, Integer>) session.getAttribute("guestCart");

                if (guestCart != null) {

                    for (Map.Entry<Integer, Integer> entry :
                            guestCart.entrySet()) {

                        Integer menuItemId = entry.getKey();
                        Integer quantity = entry.getValue();

                        if (menuItemId != null && menuItemId > 0
                                && quantity != null && quantity > 0) {

                            cartQuantities.put(menuItemId, quantity);
                        }
                    }
                }
            }
        }

        // 4. Send cart quantities to JSP
        req.setAttribute("cartQuantities", cartQuantities);

        // 5. Forward to menu.jsp
        RequestDispatcher dispatcher =
                req.getRequestDispatcher("/menu.jsp");

        dispatcher.forward(req, resp);
    }
}
