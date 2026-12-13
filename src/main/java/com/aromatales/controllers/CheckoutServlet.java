
package com.aromatales.controllers;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import com.aromatales.dao.CartDAO;
import com.aromatales.dao.MenuItemDAO;
import com.aromatales.dao.UserAddressDAO;

import com.aromatales.daoimplementation.CartDAOImpl;
import com.aromatales.daoimplementation.MenuItemDAOImpl;
import com.aromatales.daoimplementation.UserAddressDAOImpl;

import com.aromatales.model.CartItem;
import com.aromatales.model.MenuItem;
import com.aromatales.model.UserAddress;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private CartDAO cartDAO;
    private MenuItemDAO menuItemDAO;
    private UserAddressDAO addressDAO;

    @Override
    public void init() throws ServletException {
        cartDAO = new CartDAOImpl();
        menuItemDAO = new MenuItemDAOImpl();
        addressDAO = new UserAddressDAOImpl();
    }

    // LOAD CHECKOUT PAGE
    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        Integer userId = (Integer) session.getAttribute("userId");

        // USER MUST LOGIN BEFORE CHECKOUT
        if (userId == null) {
            session.setAttribute("redirectAfterLogin", "checkout");

            response.sendRedirect(
                request.getContextPath() + "/login"
            );
            return;
        }

        // LOAD CART ITEMS
        List<CartItem> cartItems = cartDAO.getCartItems(userId);

        if (cartItems == null || cartItems.isEmpty()) {
            session.setAttribute(
                "checkoutError",
                "Your cart is empty. Add items before checkout."
            );

            response.sendRedirect(
                request.getContextPath() + "/cart"
            );
            return;
        }

        List<MenuItem> menuItems = new ArrayList<>();
        double itemTotal = 0.0;

        // LOAD MENU DETAILS AND CALCULATE TOTAL
        for (CartItem cartItem : cartItems) {

            MenuItem menuItem =
                menuItemDAO.getMenuItemById(cartItem.getMenuItemId());

            if (menuItem == null || !menuItem.isAvailable()) {

                session.setAttribute(
                    "checkoutError",
                    "One or more items in your cart are unavailable."
                );

                response.sendRedirect(
                    request.getContextPath() + "/cart"
                );
                return;
            }

            menuItems.add(menuItem);

            itemTotal +=
                menuItem.getPrice() * cartItem.getQuantity();
        }

        // LOAD ALL SAVED ADDRESSES
        List<UserAddress> addresses =
            addressDAO.getAddressesByUserId(userId);

        if (addresses == null) {
            addresses = new ArrayList<>();
        }

        // SAMPLE BILL CALCULATION
        double deliveryFee = itemTotal >= 199 ? 0 : 30;
        double platformFee = 5;
        double grandTotal = itemTotal + deliveryFee + platformFee;

        request.setAttribute("cartItems", cartItems);
        request.setAttribute("menuItems", menuItems);
        request.setAttribute("addresses", addresses);

        request.setAttribute("itemTotal", itemTotal);
        request.setAttribute("deliveryFee", deliveryFee);
        request.setAttribute("platformFee", platformFee);
        request.setAttribute("grandTotal", grandTotal);

        request.getRequestDispatcher("/checkout.jsp")
               .forward(request, response);
    }

    // SAVE NEW ADDRESS
    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        Integer userId = (Integer) session.getAttribute("userId");

        if (userId == null) {
            session.setAttribute("redirectAfterLogin", "checkout");

            response.sendRedirect(
                request.getContextPath() + "/login"
            );
            return;
        }

        String action = request.getParameter("action");

        if (!"addAddress".equals(action)) {
            response.sendRedirect(
                request.getContextPath() + "/checkout"
            );
            return;
        }

        request.setCharacterEncoding("UTF-8");

        String recipientName = request.getParameter("recipientName");
        String phone = request.getParameter("phone");
        String addressType = request.getParameter("addressType");
        String addressLine = request.getParameter("addressLine");
        String landmark = request.getParameter("landmark");
        String city = request.getParameter("city");
        String state = request.getParameter("state");
        String pincode = request.getParameter("pincode");

        boolean isDefault =
            request.getParameter("isDefault") != null;

        // VALIDATION
        if (recipientName == null || recipientName.trim().isEmpty()
                || phone == null || !phone.matches("[6-9][0-9]{9}")
                || addressType == null
                || addressLine == null || addressLine.trim().isEmpty()
                || city == null || city.trim().isEmpty()
                || state == null || state.trim().isEmpty()
                || pincode == null || !pincode.matches("[0-9]{6}")) {

            session.setAttribute(
                "checkoutError",
                "Please enter valid address details."
            );

            response.sendRedirect(
                request.getContextPath() + "/checkout"
            );
            return;
        }

        UserAddress address = new UserAddress(
            userId,
            addressType,
            recipientName.trim(),
            phone.trim(),
            addressLine.trim(),
            landmark == null ? "" : landmark.trim(),
            city.trim(),
            state.trim(),
            pincode.trim(),
            isDefault
        );

        int result = addressDAO.addAddress(address);

        if (result > 0) {
            session.setAttribute(
                "checkoutSuccess",
                "Your delivery address has been saved successfully."
            );
        } else {
            session.setAttribute(
                "checkoutError",
                "Unable to save your address. Please try again."
            );
        }

        response.sendRedirect(
            request.getContextPath() + "/checkout"
        );
    }
}
