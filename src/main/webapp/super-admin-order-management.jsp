
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%@ page import="java.util.List" %>
<%@ page import="java.util.Collections" %>
<%@ page import="com.aromatales.model.Order" %>
<%@ page import="com.aromatales.model.DeliveryAgent" %>

<%
    List<Order> orders =
        (List<Order>) request.getAttribute("orders");

    if (orders == null) {
        orders = Collections.emptyList();
    }

    List<DeliveryAgent> deliveryAgents =
        (List<DeliveryAgent>) request.getAttribute("deliveryAgents");

    if (deliveryAgents == null) {
        deliveryAgents = Collections.emptyList();
    }

    String message =
        (String) session.getAttribute("message");

    session.removeAttribute("message");

    int totalOrders =
        (Integer) request.getAttribute("totalOrders");

    int placedOrders =
        (Integer) request.getAttribute("placedOrders");

    int preparingOrders =
        (Integer) request.getAttribute("preparingOrders");

    int deliveredOrders =
        (Integer) request.getAttribute("deliveredOrders");

    int cancelledOrders =
        (Integer) request.getAttribute("cancelledOrders");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Order Management | AromaTales</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/botanical.css">

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

    <style>
        .order-management {
            padding: 30px;
            color: #4b3528;
        }

        .page-heading {
            margin-bottom: 25px;
        }

        .page-heading h1 {
            font-family: 'Playfair Display', serif;
            color: #8A5F41;
            margin-bottom: 8px;
        }

        .page-heading p {
            color: #806d60;
        }

        .order-stats {
            display: grid;
            grid-template-columns: repeat(5, minmax(150px, 1fr));
            gap: 18px;
            margin-bottom: 28px;
        }

        .order-stat {
            background: #fff;
            border-radius: 14px;
            padding: 20px;
            box-shadow: 0 4px 15px rgba(80, 50, 30, 0.07);
            border: 1px solid #eee3d9;
        }

        .order-stat h3 {
            font-size: 13px;
            color: #806d60;
            margin-bottom: 12px;
        }

        .order-stat strong {
            font-size: 27px;
            color: #8A5F41;
        }

        .order-toolbar {
            display: flex;
            gap: 12px;
            flex-wrap: wrap;
            margin-bottom: 20px;
        }

        .order-toolbar input,
        .order-toolbar select {
            padding: 12px 14px;
            border: 1px solid #d9c7b8;
            border-radius: 9px;
            background: #fff;
            font: inherit;
        }

        .order-toolbar input {
            flex: 1;
            min-width: 220px;
        }

        .order-table-wrapper {
            overflow-x: auto;
            background: #fff;
            border-radius: 14px;
            box-shadow: 0 4px 15px rgba(80, 50, 30, 0.07);
        }

        .order-table {
            width: 100%;
            border-collapse: collapse;
            min-width: 1250px;
        }

        .order-table th,
        .order-table td {
            padding: 15px;
            text-align: left;
            border-bottom: 1px solid #f0e7df;
        }

        .order-table th {
            background: #f3e4c9;
            color: #68452f;
            font-size: 13px;
        }

        .order-table td {
            font-size: 14px;
        }

        .order-status {
            padding: 7px 10px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: 700;
            display: inline-block;
            white-space: nowrap;
        }

        .status-PLACED {
            background: #fff0c2;
            color: #8a6500;
        }

        .status-CONFIRMED {
            background: #dcecff;
            color: #245c91;
        }

        .status-PREPARING {
            background: #fce4d5;
            color: #a34d20;
        }

        .status-OUT_FOR_DELIVERY {
            background: #e8e0ff;
            color: #6545a5;
        }

        .status-DELIVERED {
            background: #e0f1d6;
            color: #39752a;
        }

        .status-CANCELLED {
            background: #f9dddd;
            color: #a52e2e;
        }

        .status-form,
        .assign-form {
            display: flex;
            gap: 7px;
            align-items: center;
        }

        .status-form select,
        .assign-form select {
            padding: 8px;
            border: 1px solid #d9c7b8;
            border-radius: 7px;
            background: #fff;
            max-width: 170px;
        }

        .status-form button,
        .assign-form button {
            border: none;
            background: #8A5F41;
            color: white;
            padding: 9px 12px;
            border-radius: 7px;
            cursor: pointer;
            white-space: nowrap;
        }

        .status-form button:hover,
        .assign-form button:hover {
            background: #6f492f;
        }

        .assigned-agent {
            color: #39752a;
            font-weight: 600;
        }

        .unassigned-agent {
            color: #a34d20;
            font-weight: 600;
        }

        .empty-orders {
            text-align: center;
            padding: 40px;
            color: #806d60;
        }

        .message {
            background: #e8f3df;
            color: #3d702e;
            padding: 13px 16px;
            border-radius: 9px;
            margin-bottom: 18px;
        }

        @media (max-width: 900px) {
            .order-stats {
                grid-template-columns: repeat(2, 1fr);
            }
        }

        @media (max-width: 550px) {
            .order-management {
                padding: 16px;
            }

            .order-stats {
                grid-template-columns: 1fr 1fr;
                gap: 10px;
            }
        }
    </style>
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

    <div class="order-management">

        <div class="page-heading">
            <h1><i class="fas fa-receipt"></i> Order Management</h1>
            <p>Track and manage all AromaTales customer orders.</p>
        </div>

        <% if (message != null) { %>
            <div class="message">
                <i class="fas fa-circle-check"></i>
                <%= message %>
            </div>
        <% } %>

        <!-- Summary Cards -->
        <div class="order-stats">

            <div class="order-stat">
                <h3>Total Orders</h3>
                <strong><%= totalOrders %></strong>
            </div>

            <div class="order-stat">
                <h3>Placed</h3>
                <strong><%= placedOrders %></strong>
            </div>

            <div class="order-stat">
                <h3>Preparing</h3>
                <strong><%= preparingOrders %></strong>
            </div>

            <div class="order-stat">
                <h3>Delivered</h3>
                <strong><%= deliveredOrders %></strong>
            </div>

            <div class="order-stat">
                <h3>Cancelled</h3>
                <strong><%= cancelledOrders %></strong>
            </div>

        </div>

        <!-- Search and Filter -->
        <div class="order-toolbar">

            <input type="text"
                   id="orderSearch"
                   placeholder="Search order, customer or restaurant ID..."
                   onkeyup="filterOrders()">

            <select id="statusFilter" onchange="filterOrders()">
                <option value="">All Statuses</option>
                <option value="PLACED">Placed</option>
                <option value="CONFIRMED">Confirmed</option>
                <option value="PREPARING">Preparing</option>
                <option value="OUT_FOR_DELIVERY">Out for Delivery</option>
                <option value="DELIVERED">Delivered</option>
                <option value="CANCELLED">Cancelled</option>
            </select>

        </div>

        <!-- Orders Table -->
        <div class="order-table-wrapper">

            <table class="order-table" id="ordersTable">

                <thead>
                    <tr>
                        <th>Order ID</th>
                        <th>Customer ID</th>
                        <th>Restaurant ID</th>
                        <th>Subtotal</th>
                        <th>GST</th>
                        <th>Delivery</th>
                        <th>Discount</th>
                        <th>Total</th>
                        <th>Ordered At</th>
                        <th>Status</th>
                        <th>Assigned Agent</th>
                        <th>Assign Agent</th>
                        <th>Update Status</th>
                    </tr>
                </thead>

                <tbody>

                <% if (orders.isEmpty()) { %>

                    <tr>
                        <td colspan="13" class="empty-orders">
                            <i class="fas fa-box-open"></i>
                            <p>No orders found.</p>
                        </td>
                    </tr>

                <% } else {

                    for (Order order : orders) {

                        String status = order.getOrderStatus();

                        if (status == null) {
                            status = "PLACED";
                        }

                        int assignedAgentId = order.getDeliveryAgentId();

                        boolean canAssign =
                            !"DELIVERED".equals(status)
                            && !"CANCELLED".equals(status);
                %>

                    <tr data-status="<%= status %>">

                        <td>#<%= order.getOrderId() %></td>

                        <td><%= order.getUserId() %></td>

                        <td><%= order.getRestaurantId() %></td>

                        <td>₹<%= String.format("%.2f", order.getSubtotal()) %></td>

                        <td>₹<%= String.format("%.2f", order.getGstAmount()) %></td>

                        <td>₹<%= String.format("%.2f", order.getDeliveryCharge()) %></td>

                        <td>₹<%= String.format("%.2f", order.getDiscountAmount()) %></td>

                        <td>
                            <strong>
                                ₹<%= String.format("%.2f", order.getTotalAmount()) %>
                            </strong>
                        </td>

                        <td>
                            <%= order.getOrderedTime() != null
                                ? order.getOrderedTime()
                                : "N/A" %>
                        </td>

                        <td>
                            <span class="order-status status-<%= status %>">
                                <%= status.replace("_", " ") %>
                            </span>
                        </td>

                        <!-- Currently Assigned Agent -->
                        <td>
                            <% if (assignedAgentId > 0) { %>

                                <span class="assigned-agent">
                                    <i class="fas fa-user-check"></i>
                                    Agent #<%= assignedAgentId %>
                                </span>

                            <% } else { %>

                                <span class="unassigned-agent">
                                    Not Assigned
                                </span>

                            <% } %>
                        </td>

                        <!-- Assign Delivery Agent -->
                        <td>

                            <% if (canAssign) { %>

                                <form class="assign-form"
                                      method="post"
                                      action="${pageContext.request.contextPath}/admin/order-management">

                                    <input type="hidden"
                                           name="action"
                                           value="assignAgent">

                                    <input type="hidden"
                                           name="orderId"
                                           value="<%= order.getOrderId() %>">

                                    <select name="deliveryAgentId" required>

                                        <option value="">Select Agent</option>

                                        <% for (DeliveryAgent agent : deliveryAgents) { %>

                                            <option value="<%= agent.getDeliveryAgentId() %>"
                                                <%= assignedAgentId == agent.getDeliveryAgentId()
                                                    ? "selected" : "" %>>

                                                Agent #<%= agent.getDeliveryAgentId() %>

                                            </option>

                                        <% } %>

                                    </select>

                                    <button type="submit" title="Assign Agent">
                                        <i class="fas fa-user-plus"></i>
                                    </button>

                                </form>

                                <% if (deliveryAgents.isEmpty()) { %>
                                    <small>No available agents</small>
                                <% } %>

                            <% } else { %>

                                <span>Closed</span>

                            <% } %>

                        </td>

                        <!-- Update Order Status -->
                        <td>

                            <form class="status-form"
                                  method="post"
                                  action="${pageContext.request.contextPath}/admin/order-management">

                                <input type="hidden"
                                       name="action"
                                       value="updateStatus">

                                <input type="hidden"
                                       name="orderId"
                                       value="<%= order.getOrderId() %>">

                                <select name="orderStatus" required>

                                    <option value="PLACED"
                                        <%= "PLACED".equals(status) ? "selected" : "" %>>
                                        Placed
                                    </option>

                                    <option value="CONFIRMED"
                                        <%= "CONFIRMED".equals(status) ? "selected" : "" %>>
                                        Confirmed
                                    </option>

                                    <option value="PREPARING"
                                        <%= "PREPARING".equals(status) ? "selected" : "" %>>
                                        Preparing
                                    </option>

                                    <option value="OUT_FOR_DELIVERY"
                                        <%= "OUT_FOR_DELIVERY".equals(status) ? "selected" : "" %>>
                                        Out for Delivery
                                    </option>

                                    <option value="DELIVERED"
                                        <%= "DELIVERED".equals(status) ? "selected" : "" %>>
                                        Delivered
                                    </option>

                                    <option value="CANCELLED"
                                        <%= "CANCELLED".equals(status) ? "selected" : "" %>>
                                        Cancelled
                                    </option>

                                </select>

                                <button type="submit" title="Update Status">
                                    <i class="fas fa-check"></i>
                                </button>

                            </form>

                        </td>

                    </tr>

                <%  }
                   } %>

                </tbody>

            </table>

        </div>

    </div>

    <script>
        function filterOrders() {

            const searchValue =
                document.getElementById("orderSearch").value.toLowerCase();

            const selectedStatus =
                document.getElementById("statusFilter").value;

            const rows =
                document.querySelectorAll("#ordersTable tbody tr[data-status]");

            rows.forEach(row => {

                const rowText = row.innerText.toLowerCase();
                const rowStatus = row.dataset.status;

                const matchesSearch = rowText.includes(searchValue);

                const matchesStatus =
                    selectedStatus === "" || rowStatus === selectedStatus;

                row.style.display =
                    matchesSearch && matchesStatus ? "" : "none";
            });
        }
    </script>

</body>
</html>
