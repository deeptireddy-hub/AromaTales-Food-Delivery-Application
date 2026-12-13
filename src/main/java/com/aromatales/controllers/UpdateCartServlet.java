
package com.aromatales.controllers;

import java.io.IOException;
import java.util.List;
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

@WebServlet("/update-cart")
public class UpdateCartServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private CartDAO cartDAO;
    private MenuItemDAOImpl menuItemDAO;

    @Override
    public void init() throws ServletException {
        cartDAO = new CartDAOImpl();
        menuItemDAO = new MenuItemDAOImpl();
    }

    @Override
    protected void doPost(HttpServletRequest req,
                          HttpServletResponse resp)
            throws ServletException, IOException {

        // 1. Read parameters
        int menuItemId;
        String action = req.getParameter("action");

        try {
            menuItemId = Integer.parseInt(req.getParameter("menuItemId"));

            if (menuItemId <= 0) {
                resp.sendRedirect(req.getContextPath() + "/Callrestaurant");
                return;
            }

        } catch (NumberFormatException | NullPointerException e) {
            resp.sendRedirect(req.getContextPath() + "/Callrestaurant");
            return;
        }

        // 2. Validate action
        if (!"increase".equals(action) && !"decrease".equals(action)) {
            resp.sendRedirect(req.getContextPath() + "/Callrestaurant");
            return;
        }

        // 3. Get menu item
        MenuItem menuItem = menuItemDAO.getMenuItemById(menuItemId);

        if (menuItem == null) {
            resp.sendRedirect(req.getContextPath() + "/Callrestaurant");
            return;
        }

        int restaurantId = menuItem.getRestaurantId();

        // 4. Get existing session
        HttpSession session = req.getSession(false);

        if (session == null) {
            resp.sendRedirect(req.getContextPath() + "/Callrestaurant");
            return;
        }

        Object userIdObject = session.getAttribute("userId");

        // 5. Logged-in user cart
        if (userIdObject instanceof Integer) {

            int userId = (Integer) userIdObject;

            List<CartItem> cartItems = cartDAO.getCartItems(userId);

            CartItem matchingCartItem = null;

            if (cartItems != null) {
                for (CartItem item : cartItems) {
                    if (item.getMenuItemId() == menuItemId) {
                        matchingCartItem = item;
                        break;
                    }
                }
            }

            if (matchingCartItem != null) {

                int currentQuantity = matchingCartItem.getQuantity();

                if ("increase".equals(action)) {

                    cartDAO.updateCartItem(
                        matchingCartItem.getCartItemId(),
                        userId,
                        currentQuantity + 1
                    );

                } else {

                    int newQuantity = currentQuantity - 1;

                    if (newQuantity <= 0) {
                        cartDAO.removeCartItem(
                            matchingCartItem.getCartItemId(),
                            userId
                        );
                    } else {
                        cartDAO.updateCartItem(
                            matchingCartItem.getCartItemId(),
                            userId,
                            newQuantity
                        );
                    }
                }
            }

            // Recalculate logged-in cart count
            int totalCount = 0;

            List<CartItem> updatedCartItems = cartDAO.getCartItems(userId);

            if (updatedCartItems != null) {
                for (CartItem item : updatedCartItems) {
                    totalCount += item.getQuantity();
                }
            }

            updateSessionCartCount(session, totalCount);
        }

        // 6. Guest user cart
        else {

            @SuppressWarnings("unchecked")
            Map<Integer, Integer> guestCart =
                (Map<Integer, Integer>) session.getAttribute("guestCart");

            if (guestCart != null && guestCart.containsKey(menuItemId)) {

                int currentQuantity = guestCart.get(menuItemId);

                if ("increase".equals(action)) {
                    guestCart.put(menuItemId, currentQuantity + 1);
                } else {
                    int newQuantity = currentQuantity - 1;

                    if (newQuantity <= 0) {
                        guestCart.remove(menuItemId);
                    } else {
                        guestCart.put(menuItemId, newQuantity);
                    }
                }

                if (guestCart.isEmpty()) {
                    session.removeAttribute("guestCart");
                    session.removeAttribute("guestCartRestaurantId");
                } else {
                    session.setAttribute("guestCart", guestCart);
                }
            }

            // Recalculate guest cart count
            int totalCount = 0;

            if (guestCart != null) {
                for (int itemQuantity : guestCart.values()) {
                    totalCount += itemQuantity;
                }
            }

            updateSessionCartCount(session, totalCount);
        }

        // 7. Redirect to the page from which request came
        String returnUrl = req.getParameter("returnUrl");

        if (returnUrl != null
                && returnUrl.startsWith(req.getContextPath() + "/")
                && !returnUrl.startsWith("//")
                && !returnUrl.contains("\\")) {

            resp.sendRedirect(resp.encodeRedirectURL(returnUrl));

        } else {
            resp.sendRedirect(
                req.getContextPath() + "/menu?restaurantId=" + restaurantId
            );
        }
    }

    // Update cart count in session
    private void updateSessionCartCount(HttpSession session, int totalCount) {

        if (totalCount > 0) {
            session.setAttribute("cartCount", totalCount);
        } else {
            session.removeAttribute("cartCount");
        }
    }
}
