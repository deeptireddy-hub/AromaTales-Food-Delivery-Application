
package com.aromatales.controllers;

import java.io.IOException;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.aromatales.dao.CartDAO;
import com.aromatales.dao.MenuItemDAO;
import com.aromatales.dao.OrderDAO;
import com.aromatales.dao.PaymentDAO;
import com.aromatales.dao.UserAddressDAO;
import com.aromatales.dao.UserDAO;

import com.aromatales.daoimplementation.CartDAOImpl;
import com.aromatales.daoimplementation.MenuItemDAOImpl;
import com.aromatales.daoimplementation.OrderDAOImpl;
import com.aromatales.daoimplementation.PaymentDAOImpl;
import com.aromatales.daoimplementation.UserAddressDAOImpl;
import com.aromatales.daoimplementation.UserDAOImpl;

import com.aromatales.model.CartItem;
import com.aromatales.model.MenuItem;
import com.aromatales.model.Order;
import com.aromatales.model.OrderItem;
import com.aromatales.model.Payment;
import com.aromatales.model.Restaurant;
import com.aromatales.model.User;
import com.aromatales.model.UserAddress;

import com.aromatales.utility.RazorpayUtil;

import com.razorpay.RazorpayClient;
import com.razorpay.RazorpayException;

import org.json.JSONObject;

@WebServlet("/payment")
public class PaymentServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private CartDAO cartDAO;
    private MenuItemDAO menuItemDAO;
    private OrderDAO orderDAO;
    private PaymentDAO paymentDAO;
    private UserAddressDAO addressDAO;
    private UserDAO userDAO;

    @Override
    public void init() throws ServletException {

        cartDAO = new CartDAOImpl();
        menuItemDAO = new MenuItemDAOImpl();
        orderDAO = new OrderDAOImpl();
        paymentDAO = new PaymentDAOImpl();
        addressDAO = new UserAddressDAOImpl();
        userDAO = new UserDAOImpl();
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        int userId = (Integer) session.getAttribute("userId");

        try {

            // 1. Retrieve currently logged-in user

            User user = userDAO.getUserById(userId);

            if (user == null) {
                throw new IllegalArgumentException(
                        "User details not found. Please login again.");
            }

            // 2. Validate selected payment method

            String paymentMethod = request.getParameter("paymentMethod");

            List<String> allowedMethods = Arrays.asList(
                    "UPI",
                    "CREDIT_CARD",
                    "DEBIT_CARD",
                    "NET_BANKING",
                    "WALLET",
                    "COD"
            );

            if (paymentMethod == null ||
                    !allowedMethods.contains(paymentMethod)) {

                throw new IllegalArgumentException(
                        "Please select a valid payment method.");
            }

            // 3. Validate selected delivery address

            int addressId = Integer.parseInt(
                    request.getParameter("addressId"));

            List<UserAddress> addresses =
                    addressDAO.getAddressesByUserId(userId);

            UserAddress selectedAddress = null;

            for (UserAddress address : addresses) {

                if (address.getAddressId() == addressId) {
                    selectedAddress = address;
                    break;
                }
            }

            if (selectedAddress == null) {
                throw new IllegalArgumentException(
                        "Please select a valid delivery address.");
            }

            // 4. Retrieve cart

            List<CartItem> cartItems = cartDAO.getCartItems(userId);

            if (cartItems == null || cartItems.isEmpty()) {
                throw new IllegalArgumentException(
                        "Your cart is empty.");
            }

            Restaurant restaurant =
                    cartDAO.getRestaurantInCart(userId);

            if (restaurant == null) {
                throw new IllegalArgumentException(
                        "Restaurant details not found.");
            }

            // 5. Calculate subtotal and prepare order items

            double subtotal = 0;

            List<OrderItem> orderItems = new ArrayList<>();

            for (CartItem cartItem : cartItems) {

                MenuItem menuItem = menuItemDAO.getMenuItemById(
                        cartItem.getMenuItemId());

                if (menuItem == null || !menuItem.isAvailable()) {
                    throw new IllegalArgumentException(
                            "One or more cart items are unavailable.");
                }

                int quantity = cartItem.getQuantity();

                if (quantity <= 0) {
                    throw new IllegalArgumentException(
                            "Invalid item quantity.");
                }

                double price = menuItem.getPrice();

                double itemTotal = price * quantity;

                subtotal += itemTotal;

                OrderItem orderItem = new OrderItem(
                        0,
                        0,
                        menuItem.getMenuItemId(),
                        menuItem.getItemName(),
                        quantity,
                        price,
                        itemTotal
                );

                orderItems.add(orderItem);
            }

            // 6. Calculate charges on the server

            double deliveryCharge = subtotal >= 199 ? 0 : 30;
            double gstAmount = 0;
            double discountAmount = 0;

            double totalAmount = subtotal + deliveryCharge + 5;

            totalAmount = BigDecimal.valueOf(totalAmount)
                    .setScale(2, RoundingMode.HALF_UP)
                    .doubleValue();

            // 7. Create internal order

            Order order = new Order(
                    userId,
                    restaurant.getRestaurantId(),
                    addressId,
                    "PLACED",
                    subtotal,
                    gstAmount,
                    deliveryCharge,
                    discountAmount,
                    totalAmount
            );

            int orderId = orderDAO.placeOrder(order, orderItems);

            if (orderId <= 0) {
                throw new IllegalStateException(
                        "Unable to create your order.");
            }

            // 8. COD FLOW

            if ("COD".equals(paymentMethod)) {

                Payment payment = new Payment(
                        orderId,
                        "COD",
                        "PENDING",
                        totalAmount,
                        null
                );

                int paymentId = paymentDAO.addPayment(payment);

                if (paymentId <= 0) {
                    throw new IllegalStateException(
                            "Unable to save COD payment details.");
                }

                // Save order details in session

                session.setAttribute("completedOrderId", orderId);
                session.setAttribute("internalOrderId", orderId);
                session.setAttribute("paymentId", paymentId);
                session.setAttribute("paymentMethod", "COD");

                session.setAttribute("deliveryAddress", selectedAddress);

                session.setAttribute("contactless",
                        request.getParameter("contactlessHidden"));

                session.setAttribute("avoidCalling",
                        request.getParameter("avoidCallingHidden"));

                session.setAttribute("deliveryNote",
                        request.getParameter("deliveryNoteHidden"));

                // Clear cart after placing COD order

                cartDAO.clearCart(userId);

                session.setAttribute("cartCount", 0);

                // Remove any previous online payment details

                session.removeAttribute("razorpayOrderId");
                session.removeAttribute("razorpayAmount");
                session.removeAttribute("razorpayKeyId");
                session.removeAttribute("paymentTotal");

                // Redirect to order confirmation

                response.sendRedirect(
                        request.getContextPath()
                        + "/order-confirmation?orderId=" + orderId
                );

                return;
            }

            // 9. ONLINE PAYMENT FLOW - RAZORPAY

            RazorpayClient client = RazorpayUtil.getClient();

            long amountInPaise = BigDecimal.valueOf(totalAmount)
                    .multiply(BigDecimal.valueOf(100))
                    .longValueExact();

            JSONObject razorpayRequest = new JSONObject();

            razorpayRequest.put("amount", amountInPaise);
            razorpayRequest.put("currency", "INR");
            razorpayRequest.put("receipt", "AromaTales_" + orderId);

            com.razorpay.Order razorpayOrder =
                    client.orders.create(razorpayRequest);

            String razorpayOrderId = razorpayOrder.get("id");

            // 10. Save pending payment with selected method

            Payment payment = new Payment(
                    orderId,
                    paymentMethod,
                    "PENDING",
                    totalAmount,
                    null
            );

            int paymentId = paymentDAO.addPayment(payment);

            if (paymentId <= 0) {
                throw new IllegalStateException(
                        "Unable to create payment record.");
            }

            // 11. Store payment details in session

            session.setAttribute("internalOrderId", orderId);
            session.setAttribute("paymentId", paymentId);

            session.setAttribute("razorpayOrderId", razorpayOrderId);
            session.setAttribute("razorpayAmount", amountInPaise);

            session.setAttribute("razorpayKeyId",
                    RazorpayUtil.getKeyId());

            session.setAttribute("paymentTotal", totalAmount);

            session.setAttribute("deliveryAddress", selectedAddress);

            session.setAttribute("paymentMethod", paymentMethod);

            session.setAttribute("contactless",
                    request.getParameter("contactlessHidden"));

            session.setAttribute("avoidCalling",
                    request.getParameter("avoidCallingHidden"));

            session.setAttribute("deliveryNote",
                    request.getParameter("deliveryNoteHidden"));

            // 12. Send Razorpay details to JSP

            request.setAttribute("razorpayOrderId", razorpayOrderId);
            request.setAttribute("razorpayAmount", amountInPaise);

            request.setAttribute("razorpayKeyId",
                    RazorpayUtil.getKeyId());

            request.setAttribute("paymentTotal", totalAmount);

            // 13. Send current logged-in user details to JSP

            request.setAttribute("customerName", user.getUserName());
            request.setAttribute("customerEmail", user.getEmail());
            request.setAttribute("customerPhone", user.getPhone());

            request.getRequestDispatcher("/payment.jsp")
                    .forward(request, response);

        } catch (NumberFormatException e) {

            request.setAttribute("paymentError",
                    "Invalid address selection.");

            request.getRequestDispatcher("/checkout")
                    .forward(request, response);

        } catch (IllegalArgumentException e) {

            request.setAttribute("paymentError", e.getMessage());

            request.getRequestDispatcher("/checkout")
                    .forward(request, response);

        } catch (RazorpayException e) {

            e.printStackTrace();

            request.setAttribute("paymentError",
                    "Unable to connect to the payment gateway. Please try again.");

            request.getRequestDispatcher("/checkout")
                    .forward(request, response);

        } catch (Exception e) {

            e.printStackTrace();

            request.setAttribute("paymentError",
                    "Something went wrong while processing your order.");

            request.getRequestDispatcher("/checkout")
                    .forward(request, response);
        }
    }
}
