
package com.aromatales.controllers;

import java.io.IOException;
import java.sql.SQLException;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

import com.aromatales.dao.UserDAO;
import com.aromatales.dao.CartDAO;
import com.aromatales.daoimplementation.UserDAOImpl;
import com.aromatales.daoimplementation.CartDAOImpl;
import com.aromatales.model.User;
import com.aromatales.model.CartItem;
import com.aromatales.utility.PasswordUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/signup")
public class SignupServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private UserDAO userDAO;
    private CartDAO cartDAO;

    @Override
    public void init() throws ServletException {
        userDAO = new UserDAOImpl();
        cartDAO = new CartDAOImpl();
    }

    // DISPLAY SIGNUP PAGE
    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        request.getRequestDispatcher("/signup.jsp")
               .forward(request, response);
    }

    // PROCESS SIGNUP
    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        // 1. Read form details
        String userName = request.getParameter("userName");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String password = request.getParameter("password");

        // 2. Remove unnecessary spaces
        if (userName != null) {
            userName = userName.trim();
        }

        if (email != null) {
            email = email.trim().toLowerCase();
        }

        if (phone != null) {
            phone = phone.trim();
        }

        // 3. Server-side validation
        if (userName == null || userName.length() < 2
                || userName.length() > 100
                || email == null || email.isEmpty()
                || email.length() > 150
                || phone == null
                || !phone.matches("[6-9][0-9]{9}")
                || password == null
                || password.length() < 8) {

            response.sendRedirect(
                request.getContextPath() + "/signup.jsp?error=invalid"
            );
            return;
        }

        // 4. Check whether email already exists
        User existingUser = userDAO.getUserByEmail(email);

        if (existingUser != null) {
            response.sendRedirect(
                request.getContextPath() + "/signup.jsp?error=email"
            );
            return;
        }

        // 5. Hash password before saving
        String hashedPassword = PasswordUtil.hashPassword(password);

        // 6. Set default role
        String role = "CUSTOMER";

        User user = new User(
            userName,
            email,
            phone,
            hashedPassword,
            role
        );

        try {

            // 7. Insert user and get generated user ID
            int userId = userDAO.addUser(user);

            if (userId <= 0) {
                response.sendRedirect(
                    request.getContextPath() + "/signup.jsp?error=failed"
                );
                return;
            }

            // 8. Get existing session and preserve guest cart
            HttpSession session = request.getSession();

            @SuppressWarnings("unchecked")
            Map<Integer, Integer> guestCart =
                (Map<Integer, Integer>) session.getAttribute("guestCart");

            // Copy guest cart before merging
            Map<Integer, Integer> guestCartCopy = null;

            if (guestCart != null && !guestCart.isEmpty()) {
                guestCartCopy = new LinkedHashMap<>(guestCart);
            }

            // 9. Prevent session fixation
            request.changeSessionId();

            // 10. Remove password from session user object
            user.setPassword(null);

            // 11. Store new user details in session
            session.setAttribute("user", user);
            session.setAttribute("userId", userId);
            session.setAttribute("userName", user.getUserName());
            session.setAttribute("role", user.getRole());

            // 12. Merge guest cart into database cart
            if (guestCartCopy != null && !guestCartCopy.isEmpty()) {

                boolean mergeSuccessful = true;

                for (Map.Entry<Integer, Integer> entry :
                        guestCartCopy.entrySet()) {

                    int menuItemId = entry.getKey();
                    Integer quantity = entry.getValue();

                    // Skip invalid entries
                    if (menuItemId <= 0 || quantity == null
                            || quantity <= 0) {

                        if (guestCart != null) {
                            guestCart.remove(menuItemId);
                        }

                        continue;
                    }

                    // Add guest cart item to database
                    int result = cartDAO.addToCart(
                        userId,
                        menuItemId,
                        quantity
                    );

                    if (result <= 0) {
                        mergeSuccessful = false;
                        break;
                    }

                    // Remove only successfully transferred item
                    if (guestCart != null) {
                        guestCart.remove(menuItemId);
                    }
                }

                // If merge fails, preserve remaining guest items
                if (!mergeSuccessful) {

                    // Update badge with the database cart count
                    updateCartCount(session, userId);

                    response.sendRedirect(
                        request.getContextPath() + "/cart?error=cartMerge"
                    );
                    return;
                }

                // Remove guest cart attributes after successful merge
                session.removeAttribute("guestCart");
                session.removeAttribute("guestCartRestaurantId");
            }

            // 13. Calculate total cart quantity from database
            updateCartCount(session, userId);

         // 14. Signup successful - redirect to the requested page
            String redirectAfterLogin =
                    (String) session.getAttribute("redirectAfterLogin");

            if ("checkout".equals(redirectAfterLogin)) {

                session.removeAttribute("redirectAfterLogin");

                response.sendRedirect(
                    request.getContextPath() + "/checkout"
                );

            } else {

                response.sendRedirect(
                    request.getContextPath() + "/Callrestaurant"
                );
            }

        } catch (RuntimeException e) {

            // Handle duplicate email or phone number
            Throwable cause = e;

            while (cause != null) {

                if (cause instanceof SQLException) {

                    SQLException sqlException = (SQLException) cause;

                    if (sqlException.getErrorCode() == 1062) {

                        response.sendRedirect(
                            request.getContextPath()
                            + "/signup.jsp?error=duplicate"
                        );
                        return;
                    }
                }

                cause = cause.getCause();
            }

            e.printStackTrace();

            response.sendRedirect(
                request.getContextPath() + "/signup.jsp?error=failed"
            );
        }
    }

    // Calculate and update cart count in session
    private void updateCartCount(HttpSession session, int userId) {

        int totalCount = 0;

        List<CartItem> cartItems = cartDAO.getCartItems(userId);

        if (cartItems != null) {
            for (CartItem item : cartItems) {
                totalCount += item.getQuantity();
            }
        }

        if (totalCount > 0) {
            session.setAttribute("cartCount", totalCount);
        } else {
            session.removeAttribute("cartCount");
        }
    }
}
