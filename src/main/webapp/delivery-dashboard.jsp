<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.aromatales.model.Order" %>
<%@ page import="com.aromatales.model.DeliveryAgent" %>

<%
    DeliveryAgent agent =
        (DeliveryAgent) request.getAttribute("agent");

    List<Order> orders =
        (List<Order>) request.getAttribute("orders");

    if (agent == null || orders == null) {
        response.sendRedirect(request.getContextPath() + "/delivery/dashboard");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Delivery Agent Dashboard | AromaTales</title>
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/delivery-dashboard.css">
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/botanical.css">
</head>
<body>

	 <!-- Botanical Background -->
    <div class="botanical-layer">
        <i class="fa-solid fa-leaf botanical-leaf leaf-1"></i>
        <i class="fa-solid fa-leaf botanical-leaf leaf-2"></i>
        <i class="fa-solid fa-leaf botanical-leaf leaf-3"></i>
        <i class="fa-solid fa-leaf botanical-leaf leaf-4"></i>
        <i class="fa-solid fa-leaf botanical-leaf leaf-5"></i>
        <i class="fa-solid fa-leaf botanical-leaf leaf-6"></i>
    </div>
	
<header class="navbar">
    <h2><i class="fas fa-leaf"></i> AromaTales</h2>
    <span>Delivery Partner Dashboard</span>
    <a href="${pageContext.request.contextPath}/logout">
        <i class="fas fa-sign-out-alt"></i> Logout
    </a>
</header>

<main class="container">

    <section class="welcome">
        <div>
            <h1>Welcome, Delivery Partner!</h1>
            <p>Manage your assigned deliveries here.</p>
        </div>

        <div class="agent-info">
            <p><strong>Agent ID:</strong>
                <%= agent.getDeliveryAgentId() %></p>
            <p><strong>Vehicle:</strong>
                <%= agent.getVehicleType() %></p>
            <p><strong>Vehicle Number:</strong>
                <%= agent.getVehicleNumber() %></p>
        </div>
    </section>

    <section class="orders-section">
        <h2><i class="fas fa-box"></i> My Assigned Orders</h2>

        <% if (orders.isEmpty()) { %>
            <div class="empty-state">
                <i class="fas fa-box-open"></i>
                <h3>No orders assigned yet</h3>
                <p>New delivery assignments will appear here.</p>
            </div>
        <% } else { %>

            <div class="table-wrapper">
                <table>
                    <thead>
                        <tr>
                            <th>Order ID</th>
                            <th>Restaurant ID</th>
                            <th>Order Amount</th>
                            <th>Order Status</th>
                        </tr>
                    </thead>

                    <tbody>
                    <% for (Order order : orders) { %>
                        <tr>
                            <td>#<%= order.getOrderId() %></td>
                            <td><%= order.getRestaurantId() %></td>
                            <td>₹<%= order.getTotalAmount() %></td>
                            <td>
                                <span class="status">
                                    <%= order.getOrderStatus() %>
                                </span>
                            </td>
                        </tr>
                    <% } %>
                    </tbody>
                </table>
            </div>

        <% } %>
    </section>

</main>

</body>
</html>
