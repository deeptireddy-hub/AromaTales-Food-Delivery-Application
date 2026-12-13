
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List, java.util.Map, java.text.SimpleDateFormat" %>
<%@ page import="com.aromatales.model.Order" %>
<%@ page import="com.aromatales.model.OrderItem" %>
<%@ page import="com.aromatales.model.Payment" %>

<%
    List<Order> orders =
        (List<Order>) request.getAttribute("orders");

    Map<Integer, Payment> paymentMap =
        (Map<Integer, Payment>) request.getAttribute("paymentMap");

    Map<Integer, List<OrderItem>> orderItemsMap =
        (Map<Integer, List<OrderItem>>) request.getAttribute("orderItemsMap");

    String errorMessage =
        (String) request.getAttribute("errorMessage");

    SimpleDateFormat dateFormat =
        new SimpleDateFormat("dd MMM yyyy, hh:mm a");

    String contextPath = request.getContextPath();
%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>My Orders | AromaTales</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/order-history.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/botanical.css">

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@500;600;700&display=swap"
          rel="stylesheet">

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css">
</head>

<body>

    <!-- Botanical Animation -->
    <div class="botanical-layer">

        <div class="botanical-glow glow-left"></div>
        <div class="botanical-glow glow-right"></div>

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

    <!-- Navbar -->
    <header class="navbar">

        <a href="<%= contextPath %>/Callrestaurant" class="logo">
            <i class="fa-solid fa-leaf"></i>
            <span>AromaTales</span>
        </a>

        <nav class="nav-links">

            <a href="<%= contextPath %>/Callrestaurant">
                Home
            </a>

            <a href="<%= contextPath %>/cart">
                <i class="fa-solid fa-bag-shopping"></i> Cart
            </a>

            <a href="<%= contextPath %>/profile">
                <i class="fa-regular fa-user"></i> Profile
            </a>

        </nav>

    </header>


    <!-- Order History Section -->
    <main class="orders-container">

        <section class="page-heading">

            <span class="eyebrow">YOUR FOOD JOURNEY</span>

            <h1>My Orders</h1>

            <p>Every order has a story. Revisit your favourite meals.</p>

        </section>


        <% if (errorMessage != null && !errorMessage.trim().isEmpty()) { %>

            <div class="error-message">
                <i class="fa-solid fa-circle-exclamation"></i>
                <%= errorMessage %>
            </div>

        <% } %>


        <% if (orders == null || orders.isEmpty()) { %>

            <!-- Empty Orders -->
            <section class="empty-orders">

                <div class="empty-icon">
                    <i class="fa-solid fa-bowl-food"></i>
                </div>

                <h2>No orders yet!</h2>

                <p>
                    Looks like you haven't placed any orders.
                    Discover something delicious today.
                </p>

                <a href="<%= contextPath %>/Callrestaurant"
                   class="browse-btn">
                    <i class="fa-solid fa-utensils"></i>
                    Explore Restaurants
                </a>

            </section>

        <% } else { %>

            <section class="orders-list">

                <% for (Order order : orders) {

                    int orderId = order.getOrderId();

                    List<OrderItem> items =
                        orderItemsMap != null
                        ? orderItemsMap.get(orderId)
                        : null;

                    Payment payment =
                        paymentMap != null
                        ? paymentMap.get(orderId)
                        : null;

                    String status = order.getOrderStatus() != null
                        ? order.getOrderStatus().toLowerCase().replace("_", "-")
                        : "unknown";

                    String paymentMethod = "N/A";
                    String paymentStatus = "N/A";

                    if (payment != null) {

                        if (payment.getPaymentMethod() != null) {
                            paymentMethod = payment.getPaymentMethod()
                                .replace("_", " ");
                        }

                        if (payment.getPaymentStatus() != null) {
                            paymentStatus = payment.getPaymentStatus();
                        }
                    }
                %>

                    <!-- Individual Order Card -->
                    <article class="order-card">

                        <!-- Order Header -->
                        <div class="order-header">

                            <div class="order-info">

                                <span class="order-label">ORDER ID</span>

                                <h2>#<%= orderId %></h2>

                                <p class="order-date">
                                    <i class="fa-regular fa-calendar"></i>

                                    <%
                                        if (order.getOrderedTime() != null) {
                                            out.print(dateFormat.format(
                                                order.getOrderedTime()
                                            ));
                                        } else {
                                            out.print("Date unavailable");
                                        }
                                    %>
                                </p>

                            </div>

                            <span class="status-badge status-<%= status %>">
                                <%= order.getOrderStatus() != null
                                    ? order.getOrderStatus().replace("_", " ")
                                    : "UNKNOWN" %>
                            </span>

                        </div>


                        <!-- Ordered Items -->
                        <div class="order-items">

                            <% if (items != null && !items.isEmpty()) {

                                for (OrderItem item : items) {

                                    String imagePath = item.getItemImage();

                                    if (imagePath == null || imagePath.trim().isEmpty()) {
                                        imagePath = "images/default-food.png";
                                    } else if (!imagePath.startsWith("http")
                                            && !imagePath.startsWith("/")) {
                                        imagePath = imagePath.startsWith("images/")
                                            ? imagePath
                                            : "images/" + imagePath;
                                    }
                            %>

                                <div class="ordered-item">

                                    <div class="food-image">

                                        <img
                                            src="<%= contextPath %>/<%= imagePath %>"
                                            alt="<%= item.getItemName() %>"
                                            onerror="this.onerror=null; this.src='<%= contextPath %>/images/default-food.png';">

                                    </div>

                                    <div class="food-details">

                                        <h3><%= item.getItemName() %></h3>

                                        <p>
                                            Quantity:
                                            <strong><%= item.getQuantity() %></strong>
                                        </p>

                                        <p>
                                            Price:
                                            ₹<%= String.format("%.2f", item.getPrice()) %>
                                        </p>

                                    </div>

                                    <div class="item-total">

                                        <span>Item Total</span>

                                        <strong>
                                            ₹<%= String.format("%.2f", item.getItemTotal()) %>
                                        </strong>

                                    </div>

                                </div>

                            <%  }

                               } else { %>

                                <p class="no-items">
                                    Order item details are unavailable.
                                </p>

                            <% } %>

                        </div>


                        <!-- Payment Details -->
                        <div class="payment-details">

                            <div class="payment-info">

                                <span class="payment-label">PAYMENT METHOD</span>

                                <p>
                                    <i class="fa-solid fa-credit-card"></i>
                                    <%= paymentMethod %>
                                </p>

                            </div>

                            <div class="payment-info">

                                <span class="payment-label">PAYMENT STATUS</span>

                                <p>
                                    <i class="fa-solid fa-circle-check"></i>
                                    <%= paymentStatus %>
                                </p>

                            </div>

                        </div>


                        <!-- Order Footer -->
                        <div class="order-card-footer">

                            <div class="total-section">

                                <span>Order Total</span>

                                <h2>
                                    ₹<%= String.format("%.2f", order.getTotalAmount()) %>
                                </h2>

                            </div>

                            <a href="<%= contextPath %>/order-details?orderId=<%= orderId %>"
                               class="details-btn">

                                View Details
                                <i class="fa-solid fa-arrow-right"></i>

                            </a>

                        </div>

                    </article>

                <% } %>

            </section>

        <% } %>

    </main>


    <!-- Footer -->
    <footer>
        <p>© 2026 AromaTales. Every flavor has a story!</p>
    </footer>

</body>
</html>
