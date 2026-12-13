
package com.aromatales.controllers;

import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.aromatales.dao.CartDAO;
import com.aromatales.dao.RestaurantDAO;
import com.aromatales.daoimplementation.CartDAOImpl;
import com.aromatales.daoimplementation.MenuItemDAOImpl;
import com.aromatales.daoimplementation.RestaurantDAOImpl;
import com.aromatales.model.CartItem;
import com.aromatales.model.MenuItem;
import com.aromatales.model.Restaurant;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private CartDAO cartDAO;
    private MenuItemDAOImpl menuItemDAO;
    private RestaurantDAO restaurantDAO;

    @Override
    public void init() throws ServletException {

        cartDAO = new CartDAOImpl();
        menuItemDAO = new MenuItemDAOImpl();
        restaurantDAO = new RestaurantDAOImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        List<MenuItem> menuItemsInCart = new ArrayList<>();
        Map<Integer, Integer> cartQuantities = new HashMap<>();

        Restaurant restaurantInCart = null;
        double subtotal = 0.0;

        // LOGGED-IN USER OR GUEST USER
        if (session != null) {

            Object userIdObject = session.getAttribute("userId");

            // 1. LOGGED-IN USER CART
            if (userIdObject instanceof Integer) {

                int userId = (Integer) userIdObject;

                List<CartItem> cartItems =
                    cartDAO.getCartItems(userId);

                if (cartItems != null) {

                    for (CartItem cartItem : cartItems) {

                        cartQuantities.put(
                            cartItem.getMenuItemId(),
                            cartItem.getQuantity()
                        );
                    }
                }

                List<MenuItem> dbMenuItems =
                    cartDAO.getMenuItemsInCart(userId);

                if (dbMenuItems != null) {
                    menuItemsInCart.addAll(dbMenuItems);
                }

                restaurantInCart =
                    cartDAO.getRestaurantInCart(userId);
            }

            // 2. GUEST USER CART
            else {

                @SuppressWarnings("unchecked")
                Map<Integer, Integer> guestCart =
                    (Map<Integer, Integer>) session.getAttribute("guestCart");

                if (guestCart != null && !guestCart.isEmpty()) {

                    cartQuantities.putAll(guestCart);

                    for (Integer menuItemId : guestCart.keySet()) {

                        MenuItem item =
                            menuItemDAO.getMenuItemById(menuItemId);

                        if (item != null) {
                            menuItemsInCart.add(item);
                        }
                    }

                    Object restaurantIdObject =
                        session.getAttribute("guestCartRestaurantId");

                    if (restaurantIdObject instanceof Integer) {

                        int restaurantId =
                            (Integer) restaurantIdObject;

                        restaurantInCart =
                            restaurantDAO.getRestaurantById(restaurantId);
                    }
                }
            }
        }

        // 3. CALCULATE SUBTOTAL
        for (MenuItem item : menuItemsInCart) {

            int quantity = cartQuantities.getOrDefault(
                item.getMenuItemId(), 0
            );

            subtotal += item.getPrice() * quantity;
        }

        // 4. SEND DATA TO cart.jsp
        request.setAttribute("menuItemsInCart", menuItemsInCart);
        request.setAttribute("cartQuantities", cartQuantities);
        request.setAttribute("restaurantInCart", restaurantInCart);
        request.setAttribute("subtotal", subtotal);

        request.getRequestDispatcher("/cart.jsp")
               .forward(request, response);
    }
}
