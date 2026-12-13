
package com.aromatales.controllers;

import java.io.IOException;
import java.util.Arrays;
import java.util.List;

import com.aromatales.dao.PaymentDAO;
import com.aromatales.daoimplementation.PaymentDAOImpl;
import com.aromatales.model.Payment;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/admin/payment-management")
public class PaymentManagementServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private PaymentDAO paymentDAO;

    private static final List<String> VALID_STATUSES =
        Arrays.asList("PENDING", "SUCCESS", "FAILED", "REFUNDED");

    @Override
    public void init() {
        paymentDAO = new PaymentDAOImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        List<Payment> payments = paymentDAO.getAllPayments();

        request.setAttribute("payments", payments);
        request.setAttribute("totalPayments", payments.size());

        request.setAttribute(
            "successfulPayments",
            paymentDAO.getPaymentCountByStatus("SUCCESS")
        );

        request.setAttribute(
            "pendingPayments",
            paymentDAO.getPaymentCountByStatus("PENDING")
        );

        request.setAttribute(
            "failedPayments",
            paymentDAO.getPaymentCountByStatus("FAILED")
        );

        request.setAttribute(
            "refundedPayments",
            paymentDAO.getPaymentCountByStatus("REFUNDED")
        );

        request.getRequestDispatcher(
            "/super-admin-payment-management.jsp"
        ).forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("updateStatus".equals(action)) {

            try {
                int paymentId = Integer.parseInt(
                    request.getParameter("paymentId")
                );

                String paymentStatus =
                    request.getParameter("paymentStatus");

                if (VALID_STATUSES.contains(paymentStatus)) {

                    int result = paymentDAO.updatePaymentStatus(
                        paymentId, paymentStatus
                    );

                    request.getSession().setAttribute(
                        "message",
                        result > 0
                            ? "Payment status updated successfully!"
                            : "Unable to update payment status."
                    );

                } else {
                    request.getSession().setAttribute(
                        "message", "Invalid payment status."
                    );
                }

            } catch (NumberFormatException e) {
                request.getSession().setAttribute(
                    "message", "Invalid payment ID."
                );
            }
        }

        response.sendRedirect(
            request.getContextPath() + "/admin/payment-management"
        );
    }
}
