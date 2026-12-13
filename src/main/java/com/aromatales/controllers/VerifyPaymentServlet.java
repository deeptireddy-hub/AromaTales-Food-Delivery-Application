
package com.aromatales.controllers;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.aromatales.dao.CartDAO;
import com.aromatales.dao.OrderDAO;
import com.aromatales.dao.PaymentDAO;

import com.aromatales.daoimplementation.CartDAOImpl;
import com.aromatales.daoimplementation.OrderDAOImpl;
import com.aromatales.daoimplementation.PaymentDAOImpl;

import com.aromatales.model.Payment;
import com.aromatales.utility.RazorpayUtil;

import com.razorpay.RazorpayClient;
import com.razorpay.RazorpayException;
import com.razorpay.Utils;

import org.json.JSONObject;

@WebServlet("/verify-payment")
public class VerifyPaymentServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private PaymentDAO paymentDAO;
    private OrderDAO orderDAO;
    private CartDAO cartDAO;

    @Override
    public void init() throws ServletException {
        paymentDAO = new PaymentDAOImpl();
        orderDAO = new OrderDAOImpl();
        cartDAO = new CartDAOImpl();
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        String contextPath = request.getContextPath();

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect(contextPath + "/login");
            return;
        }

        Integer orderId =
                (Integer) session.getAttribute("internalOrderId");

        String expectedRazorpayOrderId =
                (String) session.getAttribute("razorpayOrderId");

        String razorpayPaymentId =
                request.getParameter("razorpay_payment_id");

        String razorpayOrderId =
                request.getParameter("razorpay_order_id");

        String razorpaySignature =
                request.getParameter("razorpay_signature");

        if (orderId == null
                || expectedRazorpayOrderId == null
                || razorpayPaymentId == null
                || razorpayOrderId == null
                || razorpaySignature == null
                || !expectedRazorpayOrderId.equals(razorpayOrderId)) {

            session.setAttribute("paymentError",
                    "Invalid payment response. Please contact support.");

            response.sendRedirect(contextPath + "/checkout");
            return;
        }

        try {

            // 1. Verify Razorpay signature
            JSONObject attributes = new JSONObject();

            attributes.put("razorpay_order_id", razorpayOrderId);
            attributes.put("razorpay_payment_id", razorpayPaymentId);
            attributes.put("razorpay_signature", razorpaySignature);

            boolean signatureValid = Utils.verifyPaymentSignature(
                    attributes,
                    System.getenv("RAZORPAY_KEY_SECRET")
            );

            if (!signatureValid) {
                throw new SecurityException(
                        "Razorpay signature verification failed.");
            }

            // 2. Fetch payment details from Razorpay
            RazorpayClient client = RazorpayUtil.getClient();

            com.razorpay.Payment razorpayPayment =
                    client.payments.fetch(razorpayPaymentId);

            String paymentStatus =
                    razorpayPayment.get("status");

            int actualAmount =
                    ((Number) razorpayPayment.get("amount")).intValue();

            Long expectedAmount =
                    (Long) session.getAttribute("razorpayAmount");

            String actualOrderId =
                    razorpayPayment.get("order_id");

            if (!"captured".equalsIgnoreCase(paymentStatus)
                    || expectedAmount == null
                    || actualAmount != expectedAmount.intValue()
                    || !razorpayOrderId.equals(actualOrderId)) {

                throw new SecurityException(
                        "Payment could not be confirmed.");
            }

            // 3. Get existing payment record
            Payment payment =
                    paymentDAO.getPaymentByOrderId(orderId);

            if (payment == null) {
                throw new IllegalStateException(
                        "Payment record not found.");
            }

            // 4. Update payment record
            payment.setPaymentStatus("SUCCESS");
            payment.setTransactionId(razorpayPaymentId);

            int paymentUpdated = paymentDAO.updatePayment(payment);

            if (paymentUpdated <= 0) {
                throw new IllegalStateException(
                        "Unable to update payment record.");
            }

            // 5. Update order status
            int orderUpdated =
                    orderDAO.updateOrderStatus(orderId, "CONFIRMED");

            if (orderUpdated <= 0) {
                throw new IllegalStateException(
                        "Unable to update order status.");
            }

            // 6. Clear cart only after successful verification
            int userId = (Integer) session.getAttribute("userId");

            cartDAO.clearCart(userId);

            session.setAttribute("cartCount", 0);
            session.setAttribute("completedOrderId", orderId);

            // Remove temporary payment information
            session.removeAttribute("internalOrderId");
            session.removeAttribute("razorpayOrderId");
            session.removeAttribute("razorpayAmount");
            session.removeAttribute("paymentId");
            session.removeAttribute("paymentTotal");

            response.sendRedirect(
                    contextPath + "/order-confirmation?orderId=" + orderId
            );

        } catch (SecurityException e) {

            e.printStackTrace();

            session.setAttribute("paymentError",
                    "Payment verification failed. Please contact support.");

            response.sendRedirect(contextPath + "/checkout");

        } catch (RazorpayException e) {

            e.printStackTrace();

            session.setAttribute("paymentError",
                    "Unable to verify payment with Razorpay. Please try again.");

            response.sendRedirect(contextPath + "/checkout");

        } catch (Exception e) {

            e.printStackTrace();

            session.setAttribute("paymentError",
                    "Something went wrong while confirming your payment.");

            response.sendRedirect(contextPath + "/checkout");
        }
    }
}
