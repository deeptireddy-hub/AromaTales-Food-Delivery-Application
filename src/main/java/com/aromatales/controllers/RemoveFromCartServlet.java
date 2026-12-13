
package com.aromatales.controllers;

import java.io.IOException;
import java.util.List;
import java.util.Map;

import com.aromatales.dao.CartDAO;
import com.aromatales.daoimplementation.CartDAOImpl;
import com.aromatales.model.CartItem;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/remove-from-cart")
public class RemoveFromCartServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private CartDAO cartDAO;

    @Override
    public void init() {
        cartDAO = new CartDAOImpl();
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null) {
            response.sendRedirect(request.getContextPath() + "/Callrestaurant");
            return;
        }

        try {
            int menuItemId = Integer.parseInt(
                request.getParameter("menuItemId")
            );

            if (menuItemId <= 0) {
                response.sendRedirect(request.getContextPath() + "/cart");
                return;
            }

            Integer userId = (Integer) session.getAttribute("userId");

            // LOGGED-IN USER
            if (userId != null) {

                List<CartItem> cartItems = cartDAO.getCartItems(userId);

                if (cartItems != null) {
                    for (CartItem item : cartItems) {

                        if (item.getMenuItemId() == menuItemId) {

                            cartDAO.removeCartItem(
                                item.getCartItemId(), userId
                            );

                            break;
                        }
                    }
                }

                // Recalculate count from database
                int totalCount = 0;

                List<CartItem> updatedCartItems =
                    cartDAO.getCartItems(userId);

                if (updatedCartItems != null) {
                    for (CartItem item : updatedCartItems) {
                        totalCount += item.getQuantity();
                    }
                }

                updateCartCount(session, totalCount);
            }

            // GUEST USER
            else {

                @SuppressWarnings("unchecked")
                Map<Integer, Integer> guestCart =
                    (Map<Integer, Integer>) session.getAttribute("guestCart");

                if (guestCart != null) {

                    guestCart.remove(menuItemId);

                    if (guestCart.isEmpty()) {
                        session.removeAttribute("guestCart");
                        session.removeAttribute("guestCartRestaurantId");
                    } else {
                        session.setAttribute("guestCart", guestCart);
                    }
                }

                // Recalculate count from guest session cart
                int totalCount = 0;

                if (guestCart != null) {
                    for (int quantity : guestCart.values()) {
                        totalCount += quantity;
                    }
                }

                updateCartCount(session, totalCount);
            }

            response.sendRedirect(request.getContextPath() + "/cart");

        } catch (NumberFormatException e) {

            response.sendRedirect(request.getContextPath() + "/cart");
        }
    }

    // Update cart count in session
    private void updateCartCount(HttpSession session, int totalCount) {

        if (totalCount > 0) {
            session.setAttribute("cartCount", totalCount);
        } else {
            session.removeAttribute("cartCount");
        }
    }
}
