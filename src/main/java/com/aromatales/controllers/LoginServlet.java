
package com.aromatales.controllers;

import java.io.IOException;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

import com.aromatales.dao.CartDAO;
import com.aromatales.dao.UserDAO;
import com.aromatales.daoimplementation.CartDAOImpl;
import com.aromatales.daoimplementation.UserDAOImpl;
import com.aromatales.model.CartItem;
import com.aromatales.model.User;
import com.aromatales.utility.PasswordUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private UserDAO userDAO;
    private CartDAO cartDAO;

    @Override
    public void init() throws ServletException {
        userDAO = new UserDAOImpl();
        cartDAO = new CartDAOImpl();
    }

    // DISPLAY LOGIN PAGE
    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        request.getRequestDispatcher("/login.jsp")
               .forward(request, response);
    }

    // PROCESS LOGIN
    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        // 1. Read login details
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if (email == null || password == null
                || email.trim().isEmpty()
                || password.isEmpty()) {

            response.sendRedirect(
                request.getContextPath() + "/login.jsp?error=invalid"
            );
            return;
        }

        email = email.trim().toLowerCase();

        // 2. Fetch user using email
        User user = userDAO.getUserByEmail(email);

        if (user == null || user.getPassword() == null) {

            response.sendRedirect(
                request.getContextPath() + "/login.jsp?error=invalid"
            );
            return;
        }

        // 3. Verify password
        boolean passwordMatched;

        try {

            passwordMatched = PasswordUtil.checkPassword(
                password,
                user.getPassword()
            );

        } catch (IllegalArgumentException e) {

            passwordMatched = false;
        }

        if (!passwordMatched) {

            response.sendRedirect(
                request.getContextPath() + "/login.jsp?error=invalid"
            );
            return;
        }

        // 4. Get existing session and preserve guest cart
        HttpSession session = request.getSession();

        @SuppressWarnings("unchecked")
        Map<Integer, Integer> guestCart =
            (Map<Integer, Integer>) session.getAttribute("guestCart");

        // Make a copy of guest cart before merging
        Map<Integer, Integer> guestCartCopy = null;

        if (guestCart != null && !guestCart.isEmpty()) {

            guestCartCopy = new LinkedHashMap<>(guestCart);
        }

        // 5. Prevent session fixation
        request.changeSessionId();

        // 6. Store logged-in user details in session
        user.setPassword(null);

        session.setAttribute("user", user);
        session.setAttribute("userId", user.getUserId());
        session.setAttribute("userName", user.getUserName());
        session.setAttribute("role", user.getRole());

        // 7. Merge guest cart into database cart
        if (guestCartCopy != null && !guestCartCopy.isEmpty()) {

            boolean mergeSuccessful = true;

            for (Map.Entry<Integer, Integer> entry :
                    guestCartCopy.entrySet()) {

                int menuItemId = entry.getKey();
                Integer quantity = entry.getValue();

                // Skip invalid cart entries
                if (menuItemId <= 0 || quantity == null || quantity <= 0) {
                    continue;
                }

                // Add guest item to logged-in user's database cart
                int result = cartDAO.addToCart(
                    user.getUserId(),
                    menuItemId,
                    quantity
                );

                if (result <= 0) {

                    mergeSuccessful = false;
                    break;
                }
            }

            // If merging fails, preserve guest cart
            if (!mergeSuccessful) {

                response.sendRedirect(
                    request.getContextPath() + "/cart?error=cartMerge"
                );
                return;
            }

            // Remove guest cart only after successful merge
            session.removeAttribute("guestCart");
            session.removeAttribute("guestCartRestaurantId");
        }

     // 8. Calculate total cart quantity from database
        int totalCount = 0;

        List<CartItem> cartItems = cartDAO.getCartItems(user.getUserId());

        if (cartItems != null) {
            for (CartItem item : cartItems) {
                totalCount += item.getQuantity();
            }
        }

        // Store cart count in session
        if (totalCount > 0) {
            session.setAttribute("cartCount", totalCount);
        } else {
            session.removeAttribute("cartCount");
        }

     // 9. Redirect based on user role
        String role = user.getRole();

        if ("SUPER_ADMIN".equals(role)) {
            response.sendRedirect(request.getContextPath() + "/super-admin-dashboard");

        } else if ("ADMIN".equals(role)) {
            response.sendRedirect(request.getContextPath() + "/admin-dashboard.jsp");

        } else if ("DELIVERY_AGENT".equals(role)) {
            response.sendRedirect(request.getContextPath() + "/delivery-dashboard.jsp");

        } else {
            String redirectAfterLogin =
                    (String) session.getAttribute("redirectAfterLogin");

            if ("checkout".equals(redirectAfterLogin)) {
                session.removeAttribute("redirectAfterLogin");
                response.sendRedirect(request.getContextPath() + "/checkout");
            } else {
                response.sendRedirect(request.getContextPath() + "/Callrestaurant");
            }
        }
    }
}
