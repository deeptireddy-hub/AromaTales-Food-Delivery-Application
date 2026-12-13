
package com.aromatales.controllers;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.aromatales.dao.OrderDAO;
import com.aromatales.dao.PaymentDAO;

import com.aromatales.daoimplementation.OrderDAOImpl;
import com.aromatales.daoimplementation.PaymentDAOImpl;

import com.aromatales.model.Order;
import com.aromatales.model.Payment;

import com.aromatales.utility.RazorpayUtil;

import com.razorpay.RazorpayClient;
import com.razorpay.RazorpayException;

@WebServlet("/payment-failed")
public class PaymentFailedServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private OrderDAO orderDAO;
    private PaymentDAO paymentDAO;

    @Override
    public void init() throws ServletException {
        orderDAO = new OrderDAOImpl();
        paymentDAO = new PaymentDAOImpl();
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String contextPath = request.getContextPath();
        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect(contextPath + "/login");
            return;
        }

        try {
            int userId = (Integer) session.getAttribute("userId");

            Integer internalOrderId =
                    (Integer) session.getAttribute("internalOrderId");

            String expectedRazorpayOrderId =
                    (String) session.getAttribute("razorpayOrderId");

            Long expectedAmount =
                    (Long) session.getAttribute("razorpayAmount");

            String razorpayPaymentId =
                    request.getParameter("razorpay_payment_id");

            String razorpayOrderId =
                    request.getParameter("razorpay_order_id");

            if (internalOrderId == null
                    || expectedRazorpayOrderId == null
                    || expectedAmount == null) {

                response.sendRedirect(contextPath + "/checkout");
                return;
            }

            // Verify the internal order belongs to this customer.
            Order order = orderDAO.getOrderById(internalOrderId);

            if (order == null || order.getUserId() != userId) {
                response.sendError(HttpServletResponse.SC_FORBIDDEN);
                return;
            }

            // Do not accept an order ID supplied by the browser
            // unless it matches the order stored in the session.
            if (razorpayOrderId == null
                    || !expectedRazorpayOrderId.equals(razorpayOrderId)) {

                response.sendError(HttpServletResponse.SC_BAD_REQUEST);
                return;
            }

            // A payment ID is required to verify the failed attempt.
            if (razorpayPaymentId == null
                    || razorpayPaymentId.isBlank()) {

                session.setAttribute(
                    "paymentError",
                    "Payment was not completed. Please try again."
                );

                forwardToPayment(request, response, contextPath);
                return;
            }

            // Fetch the payment directly from Razorpay.
            RazorpayClient client = RazorpayUtil.getClient();

            com.razorpay.Payment razorpayPayment =
                    client.payments.fetch(razorpayPaymentId);

            String fetchedOrderId =
                    razorpayPayment.get("order_id");

            String fetchedStatus =
                    razorpayPayment.get("status");

            Number fetchedAmount =
                    (Number) razorpayPayment.get("amount");

            // Validate the payment against the current checkout session.
            if (!expectedRazorpayOrderId.equals(fetchedOrderId)
                    || fetchedAmount == null
                    || fetchedAmount.longValue() != expectedAmount) {

                response.sendError(HttpServletResponse.SC_BAD_REQUEST);
                return;
            }

            // Only mark it FAILED when Razorpay confirms that status.
            if (!"failed".equalsIgnoreCase(fetchedStatus)) {

                session.setAttribute(
                    "paymentError",
                    "The payment status could not be confirmed. Please retry."
                );

                forwardToPayment(request, response, contextPath);
                return;
            }

            // Retrieve the existing payment record.
            Payment payment =
                    paymentDAO.getPaymentByOrderId(internalOrderId);

            if (payment == null) {
                throw new ServletException(
                    "Payment record was not found for this order."
                );
            }

            // Never overwrite a successful payment.
            if ("SUCCESS".equalsIgnoreCase(payment.getPaymentStatus())) {
                response.sendRedirect(
                    contextPath + "/order-confirmation?orderId="
                    + internalOrderId
                );
                return;
            }

            // Update the existing payment record.
            payment.setPaymentStatus("FAILED");
            payment.setTransactionId(razorpayPaymentId);

            int updated = paymentDAO.updatePayment(payment);

            if (updated <= 0) {
                throw new ServletException(
                    "Unable to update failed payment status."
                );
            }

            session.setAttribute(
                "paymentError",
                "Payment failed. Your cart is safe. You can try again."
            );

            // Keep the order PLACED and preserve the cart.
            forwardToPayment(request, response, contextPath);

        } catch (RazorpayException e) {

            e.printStackTrace();

            session.setAttribute(
                "paymentError",
                "Unable to verify the payment with Razorpay. Please try again."
            );

            forwardToPayment(request, response, contextPath);

        } catch (Exception e) {

            e.printStackTrace();

            session.setAttribute(
                "paymentError",
                "Something went wrong while checking your payment."
            );

            forwardToPayment(request, response, contextPath);
        }
    }

    private void forwardToPayment(HttpServletRequest request,
                                  HttpServletResponse response,
                                  String contextPath)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        request.setAttribute(
            "razorpayOrderId",
            session.getAttribute("razorpayOrderId")
        );

        request.setAttribute(
            "razorpayKeyId",
            session.getAttribute("razorpayKeyId")
        );

        request.setAttribute(
            "razorpayAmount",
            session.getAttribute("razorpayAmount")
        );

        request.setAttribute(
            "paymentTotal",
            session.getAttribute("paymentTotal")
        );

        request.getRequestDispatcher("/payment.jsp")
               .forward(request, response);
    }
}
