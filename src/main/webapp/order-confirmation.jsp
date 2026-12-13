
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.aromatales.model.Order" %>
<%@ page import="com.aromatales.model.OrderItem" %>
<%@ page import="com.aromatales.model.Payment" %>
<%@ page import="java.util.List" %>

<%
    Order order = (Order) request.getAttribute("order");
    Payment payment = (Payment) request.getAttribute("payment");

    List<OrderItem> orderItems =
        (List<OrderItem>) request.getAttribute("orderItems");

    String contextPath = request.getContextPath();

    if (order == null || payment == null || orderItems == null) {
        response.sendRedirect(contextPath + "/Callrestaurant");
        return;
    }

    boolean isCOD =
        "COD".equalsIgnoreCase(payment.getPaymentMethod());

    String paymentMethod = payment.getPaymentMethod();

    if ("CREDIT_CARD".equalsIgnoreCase(paymentMethod)) {
        paymentMethod = "Credit Card";
    } else if ("DEBIT_CARD".equalsIgnoreCase(paymentMethod)) {
        paymentMethod = "Debit Card";
    } else if ("NET_BANKING".equalsIgnoreCase(paymentMethod)) {
        paymentMethod = "Net Banking";
    } else if ("UPI".equalsIgnoreCase(paymentMethod)) {
        paymentMethod = "UPI";
    } else if ("WALLET".equalsIgnoreCase(paymentMethod)) {
        paymentMethod = "Wallet";
    } else if ("COD".equalsIgnoreCase(paymentMethod)) {
        paymentMethod = "Cash on Delivery";
    }

    String paymentStatusText =
        isCOD ? "Pay on Delivery" : "Paid";

    String transactionId = payment.getTransactionId();
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Order Confirmed | AromaTales</title>

    <link rel="stylesheet"
        href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

    <link rel="stylesheet"
        href="<%= contextPath %>/order-confirmation.css">

    <link rel="stylesheet"
        href="<%= contextPath %>/botanical.css">
</head>

<body>

    <div class="botanical-layer">
        <i class="fa-solid fa-leaf botanical-leaf leaf-1"></i>
        <i class="fa-solid fa-leaf botanical-leaf leaf-2"></i>
        <i class="fa-solid fa-leaf botanical-leaf leaf-3"></i>
        <i class="fa-solid fa-leaf botanical-leaf leaf-4"></i>
        <i class="fa-solid fa-leaf botanical-leaf leaf-5"></i>
        <i class="fa-solid fa-leaf botanical-leaf leaf-6"></i>
        <i class="fa-solid fa-leaf botanical-leaf leaf-7"></i>
        <i class="fa-solid fa-leaf botanical-leaf leaf-8"></i>
        <i class="fa-solid fa-leaf botanical-leaf leaf-9"></i>
        <i class="fa-solid fa-leaf botanical-leaf leaf-10"></i>
        <i class="fa-solid fa-leaf botanical-leaf leaf-11"></i>
        <i class="fa-solid fa-leaf botanical-leaf leaf-12"></i>
    </div>

    <div class="confirmation-container">

        <div class="success-icon">
            <span>&#10003;</span>
        </div>

        <h1>Order Confirmed!</h1>

        <p class="success-message">
            Your delicious journey is about to begin.
        </p>

        <div class="brand-message">
            <i class="fa-solid fa-leaf"></i>
            <h2>AromaTales</h2>
            <p>Every flavor has a story!</p>
        </div>

        <div class="order-card">

            <!-- Order Header -->

            <div class="order-header">

                <div>
                    <span class="label">Order ID</span>
                    <h3>#<%= order.getOrderId() %></h3>
                </div>

                <span class="status-badge">
                    <%= order.getOrderStatus() %>
                </span>

            </div>

            <div class="divider"></div>

            <!-- Order Items -->

            <h3 class="section-title">Your Order</h3>

            <div class="items-list">

                <% for (OrderItem item : orderItems) { %>

                    <div class="item-row">

                        <div class="item-details">
                            <h4><%= item.getItemName() %></h4>
                            <p>Quantity: <%= item.getQuantity() %></p>
                        </div>

                        <span class="item-price">
                            ₹<%= String.format("%.2f", item.getItemTotal()) %>
                        </span>

                    </div>

                <% } %>

            </div>

            <div class="divider"></div>

            <!-- Payment Summary -->

            <h3 class="section-title">Payment Summary</h3>

            <div class="summary-row">
                <span>Subtotal</span>
                <span>
                    ₹<%= String.format("%.2f", order.getSubtotal()) %>
                </span>
            </div>

            <div class="summary-row">
                <span>GST</span>
                <span>
                    ₹<%= String.format("%.2f", order.getGstAmount()) %>
                </span>
            </div>

            <div class="summary-row">
                <span>Delivery Fee</span>
                <span>
                    ₹<%= String.format("%.2f", order.getDeliveryCharge()) %>
                </span>
            </div>

            <div class="summary-row">
                <span>Discount</span>
                <span>
                    - ₹<%= String.format("%.2f", order.getDiscountAmount()) %>
                </span>
            </div>

            <div class="divider"></div>

            <div class="total-row">

                <strong>
                    <%= isCOD ? "Order Total" : "Total Paid" %>
                </strong>

                <strong>
                    ₹<%= String.format("%.2f", order.getTotalAmount()) %>
                </strong>

            </div>

            <!-- Payment Details -->

            <div class="payment-details">

                <p>
                    Payment Method:
                    <strong><%= paymentMethod %></strong>
                </p>

                <p>
                    Payment Status:
                    <strong class="<%= isCOD ? "pending" : "paid" %>">
                        <%= paymentStatusText %>
                    </strong>
                </p>

                <% if (!isCOD && transactionId != null
                        && !transactionId.trim().isEmpty()) { %>

                    <p>
                        Transaction ID:
                        <strong><%= transactionId %></strong>
                    </p>

                <% } %>

                <% if (isCOD) { %>

                    <p class="cod-message">
                        <i class="fa-solid fa-truck"></i>
                        Please pay when your order is delivered.
                    </p>

                <% } %>

            </div>

        </div>

        <!-- Bottom Actions -->

        <div class="bottom-actions">

            <p>Thank you for ordering with us!</p>

            <a href="<%= contextPath %>/Callrestaurant"
               class="home-button">

                Continue Exploring

            </a>

        </div>

    </div>

</body>
</html>
