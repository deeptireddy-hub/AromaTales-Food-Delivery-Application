
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.aromatales.model.Order" %>
<%@ page import="com.aromatales.model.OrderItem" %>
<%@ page import="com.aromatales.model.Payment" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>

<%
    Order order = (Order) request.getAttribute("order");
    List<OrderItem> items =
        (List<OrderItem>) request.getAttribute("items");
    Payment payment = (Payment) request.getAttribute("payment");

    String contextPath = request.getContextPath();

    SimpleDateFormat dateFormat =
        new SimpleDateFormat("dd MMM yyyy, hh:mm a");

    String orderDate = order.getOrderedTime() != null
        ? dateFormat.format(order.getOrderedTime())
        : "Not available";

    String paymentDate = payment != null &&
        payment.getPaymentDate() != null
        ? dateFormat.format(payment.getPaymentDate())
        : "Not available";

    String orderStatus = order.getOrderStatus() != null
        ? order.getOrderStatus().replace("_", " ")
        : "UNKNOWN";

    String paymentStatus = payment != null &&
        payment.getPaymentStatus() != null
        ? payment.getPaymentStatus()
        : "NOT AVAILABLE";

    String paymentMethod = payment != null &&
        payment.getPaymentMethod() != null
        ? payment.getPaymentMethod().replace("_", " ")
        : "NOT AVAILABLE";

    String transactionId = payment != null &&
        payment.getTransactionId() != null &&
        !payment.getTransactionId().trim().isEmpty()
        ? payment.getTransactionId()
        : "Not applicable";
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Order Details | AromaTales</title>

    <link rel="stylesheet"
        href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css">

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@500;600;700&display=swap"
        rel="stylesheet">

    <link rel="stylesheet"
      href="${pageContext.request.contextPath}/botanical.css">

<link rel="stylesheet"
      href="${pageContext.request.contextPath}/order-details.css">
</head>

<body>

    <!-- Botanical Background -->
    <div class="botanical-layer">
        <div class="botanical-glow glow-left"></div>
        <div class="botanical-glow glow-right"></div>

        <div class="botanical-leaf leaf-1"></div>
        <div class="botanical-leaf leaf-2"></div>
        <div class="botanical-leaf leaf-3"></div>
        <div class="botanical-leaf leaf-4"></div>
        <div class="botanical-leaf leaf-5"></div>
        <div class="botanical-leaf leaf-6"></div>
        <div class="botanical-leaf leaf-7"></div>
        <div class="botanical-leaf leaf-8"></div>
        <div class="botanical-leaf leaf-9"></div>
        <div class="botanical-leaf leaf-10"></div>
        <div class="botanical-leaf leaf-11"></div>
        <div class="botanical-leaf leaf-12"></div>
    </div>

    <!-- Navbar -->
    <header class="navbar">

        <a href="<%= contextPath %>/Callrestaurant" class="logo">
            <i class="fa-solid fa-leaf"></i>
            <span>AromaTales</span>
        </a>

        <nav class="nav-links">
            <a href="<%= contextPath %>/Callrestaurant">Home</a>

            <a href="<%= contextPath %>/cart">
                <i class="fa-solid fa-bag-shopping"></i> Cart
            </a>

            <a href="<%= contextPath %>/profile">
                <i class="fa-regular fa-user"></i> Profile
            </a>
        </nav>

    </header>

    <main class="details-container">

        <!-- Page Heading -->
        <section class="page-heading">
            <span class="heading-icon">
                <i class="fa-solid fa-receipt"></i>
            </span>

            <h1>Order Details</h1>

            <p>Every order has a story. Here's yours!</p>
        </section>

        <!-- Order Summary -->
        <section class="details-card">

            <div class="card-heading">
                <h2>Order Information</h2>

                <span class="status-badge">
                    <%= orderStatus %>
                </span>
            </div>

            <div class="info-grid">

                <div class="info-item">
                    <span>Order ID</span>
                    <strong>#<%= order.getOrderId() %></strong>
                </div>

                <div class="info-item">
                    <span>Order Date</span>
                    <strong><%= orderDate %></strong>
                </div>

                <div class="info-item">
                    <span>Order Status</span>
                    <strong><%= orderStatus %></strong>
                </div>

            </div>

        </section>

        <!-- Ordered Items -->
        <section class="details-card">

            <div class="card-heading">
                <h2>Your Items</h2>

                <span class="item-count">
                    <%= items != null ? items.size() : 0 %> items
                </span>
            </div>

            <% if (items != null && !items.isEmpty()) { %>

                <div class="ordered-items">

                    <% for (OrderItem item : items) {

                        String image = item.getItemImage();

                        if (image == null || image.trim().isEmpty()) {
                            image = "images/default-food.png";
                        }
                    %>

                        <div class="ordered-item">

                            <img
                                src="<%= contextPath %>/<%= image %>"
                                alt="<%= item.getItemName() %>"
                                class="item-image"
                                onerror="this.onerror=null;this.src='<%= contextPath %>/images/default-food.png';">

                            <div class="item-info">
                                <h3><%= item.getItemName() %></h3>

                                <p>
                                    ₹<%= String.format("%.2f", item.getPrice()) %>
                                    × <%= item.getQuantity() %>
                                </p>
                            </div>

                            <strong class="item-total">
                                ₹<%= String.format("%.2f", item.getItemTotal()) %>
                            </strong>

                        </div>

                    <% } %>

                </div>

            <% } else { %>

                <p class="empty-message">
                    No items found for this order.
                </p>

            <% } %>

        </section>

        <!-- Bill Summary -->
        <section class="details-card">

            <div class="card-heading">
                <h2>Bill Summary</h2>
            </div>

            <div class="bill-row">
                <span>Subtotal</span>
                <span>₹<%= String.format("%.2f", order.getSubtotal()) %></span>
            </div>

            <div class="bill-row">
                <span>GST</span>
                <span>₹<%= String.format("%.2f", order.getGstAmount()) %></span>
            </div>

            <div class="bill-row">
                <span>Delivery Charge</span>
                <span>₹<%= String.format("%.2f", order.getDeliveryCharge()) %></span>
            </div>

            <div class="bill-row discount-row">
                <span>Discount</span>
                <span>- ₹<%= String.format("%.2f", order.getDiscountAmount()) %></span>
            </div>

            <div class="bill-total">
                <span>Total Amount</span>
                <strong>₹<%= String.format("%.2f", order.getTotalAmount()) %></strong>
            </div>

        </section>

        <!-- Payment Details -->
        <section class="details-card">

            <div class="card-heading">
                <h2>Payment Information</h2>

                <i class="fa-solid fa-credit-card payment-icon"></i>
            </div>

            <% if (payment != null) { %>

                <div class="info-grid">

                    <div class="info-item">
                        <span>Payment Method</span>
                        <strong><%= paymentMethod %></strong>
                    </div>

                    <div class="info-item">
                        <span>Payment Status</span>
                        <strong><%= paymentStatus %></strong>
                    </div>

                    <div class="info-item">
                        <span>Amount</span>
                        <strong>
                            ₹<%= String.format("%.2f", payment.getAmount()) %>
                        </strong>
                    </div>

                    <div class="info-item">
                        <span>Transaction ID</span>
                        <strong class="transaction-id">
                            <%= transactionId %>
                        </strong>
                    </div>

                    <div class="info-item">
                        <span>Payment Date</span>
                        <strong><%= paymentDate %></strong>
                    </div>

                </div>

            <% } else { %>

                <p class="empty-message">
                    Payment information is not available.
                </p>

            <% } %>

        </section>

        <!-- Back Button -->
        <div class="back-button-container">

            <a href="<%= contextPath %>/order-history"
                class="back-button">

                <i class="fa-solid fa-arrow-left"></i>
                Back to Order History

            </a>

        </div>

    </main>

    <!-- Footer -->
    <footer>
        <p>© 2026 AromaTales. Every flavor has a story!</p>
    </footer>

</body>
</html>
