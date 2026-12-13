
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List, java.util.Map, java.text.SimpleDateFormat" %>

<%
    List<Map<String, Object>> agents =
        (List<Map<String, Object>>) request.getAttribute("agents");

    int totalAgents = (Integer) request.getAttribute("totalAgents");
    int availableAgents = (Integer) request.getAttribute("availableAgents");
    int unavailableAgents = (Integer) request.getAttribute("unavailableAgents");

    SimpleDateFormat dateFormat =
        new SimpleDateFormat("dd MMM yyyy, hh:mm a");

    String message = (String) session.getAttribute("message");
    session.removeAttribute("message");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Delivery Management | AromaTales</title>

<link rel="stylesheet"
    href="${pageContext.request.contextPath}/botanical.css">

<link rel="stylesheet"
    href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<style>
.delivery-page {
    padding: 25px;
}

.delivery-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 25px;
    flex-wrap: wrap;
    gap: 12px;
}

.delivery-header h1 {
    color: #8A5F41;
    font-family: 'Playfair Display', serif;
    margin: 0;
}

.delivery-header p {
    color: #777;
    margin-top: 7px;
}

.delivery-stats {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(190px, 1fr));
    gap: 18px;
    margin-bottom: 25px;
}

.delivery-stat {
    background: #fff;
    padding: 22px;
    border-radius: 12px;
    box-shadow: 0 3px 12px rgba(0,0,0,0.07);
    border-left: 4px solid #A77F60;
}

.delivery-stat h3 {
    color: #777;
    font-size: 14px;
    margin-bottom: 10px;
}

.delivery-stat h2 {
    color: #8A5F41;
    font-size: 27px;
    margin: 0;
}

.delivery-stat i {
    color: #A77F60;
    margin-right: 8px;
}

.delivery-toolbar {
    display: flex;
    justify-content: space-between;
    gap: 12px;
    flex-wrap: wrap;
    margin-bottom: 18px;
}

.delivery-search,
.delivery-filter {
    padding: 11px 14px;
    border: 1px solid #ddd;
    border-radius: 8px;
    font-size: 14px;
}

.delivery-search {
    min-width: 250px;
    flex: 1;
}

.delivery-table-wrapper {
    overflow-x: auto;
    background: white;
    border-radius: 12px;
    box-shadow: 0 3px 12px rgba(0,0,0,0.06);
}

.delivery-table {
    width: 100%;
    border-collapse: collapse;
    min-width: 1050px;
}

.delivery-table th {
    background: #F3E4C9;
    color: #6D4B35;
    padding: 15px;
    text-align: left;
    font-size: 13px;
}

.delivery-table td {
    padding: 15px;
    border-bottom: 1px solid #eee;
    color: #555;
    font-size: 13px;
}

.delivery-table tr:hover {
    background: #fffaf3;
}

.agent-name {
    font-weight: 600;
    color: #8A5F41;
}

.agent-contact {
    color: #777;
    line-height: 1.7;
}

.availability {
    display: inline-block;
    padding: 6px 11px;
    border-radius: 20px;
    font-size: 12px;
    font-weight: 600;
}

.available {
    background: #e5f4e9;
    color: #26743b;
}

.unavailable {
    background: #fce8e6;
    color: #b3261e;
}

.status-form button {
    border: none;
    padding: 8px 12px;
    border-radius: 7px;
    cursor: pointer;
    font-weight: 600;
}

.activate-btn {
    background: #e5f4e9;
    color: #26743b;
}

.deactivate-btn {
    background: #fce8e6;
    color: #b3261e;
}

.delivery-message {
    padding: 12px 16px;
    background: #f3e4c9;
    color: #6d4b35;
    border-radius: 8px;
    margin-bottom: 18px;
}

.empty-delivery {
    text-align: center;
    padding: 35px;
    color: #888;
}

@media(max-width: 600px) {
    .delivery-page {
        padding: 15px;
    }

    .delivery-search {
        min-width: 100%;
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

<div class="delivery-page">

    <div class="delivery-header">
        <div>
            <h1><i class="fas fa-motorcycle"></i> Delivery Management</h1>
            <p>Manage your AromaTales delivery partners.</p>
        </div>
    </div>

    <% if (message != null && !message.isEmpty()) { %>
        <div class="delivery-message">
            <i class="fas fa-info-circle"></i>
            <%= message %>
        </div>
    <% } %>

    <div class="delivery-stats">

        <div class="delivery-stat">
            <h3><i class="fas fa-users"></i> Total Agents</h3>
            <h2><%= totalAgents %></h2>
        </div>

        <div class="delivery-stat">
            <h3><i class="fas fa-check-circle"></i> Available</h3>
            <h2><%= availableAgents %></h2>
        </div>

        <div class="delivery-stat">
            <h3><i class="fas fa-times-circle"></i> Unavailable</h3>
            <h2><%= unavailableAgents %></h2>
        </div>

    </div>

    <div class="delivery-toolbar">

        <input type="text"
            id="agentSearch"
            class="delivery-search"
            placeholder="Search by name, email, phone, vehicle or ID...">

        <select id="availabilityFilter" class="delivery-filter">
            <option value="all">All Agents</option>
            <option value="available">Available</option>
            <option value="unavailable">Unavailable</option>
        </select>

    </div>

    <div class="delivery-table-wrapper">

        <table class="delivery-table">

            <thead>
                <tr>
                    <th>Agent ID</th>
                    <th>Agent Details</th>
                    <th>Vehicle Type</th>
                    <th>Vehicle Number</th>
                    <th>Joined Date</th>
                    <th>Availability</th>
                    <th>Action</th>
                </tr>
            </thead>

            <tbody id="agentTableBody">

            <% if (agents != null && !agents.isEmpty()) { %>

                <% for (Map<String, Object> agent : agents) {

                    int agentId = (Integer) agent.get("deliveryAgentId");
                    boolean isAvailable = (Boolean) agent.get("isAvailable");

                    String userName = (String) agent.get("userName");
                    String email = (String) agent.get("email");
                    String phone = (String) agent.get("phone");

                    String vehicleType = (String) agent.get("vehicleType");
                    String vehicleNumber = (String) agent.get("vehicleNumber");

                    java.sql.Timestamp createdTime =
                        (java.sql.Timestamp) agent.get("createdTime");

                    String searchText =
                        (agentId + " " + userName + " " + email + " " +
                         phone + " " + vehicleType + " " + vehicleNumber)
                        .toLowerCase();

                %>

                <tr class="agent-row"
                    data-search="<%= searchText %>"
                    data-status="<%= isAvailable ? "available" : "unavailable" %>">

                    <td>#<%= agentId %></td>

                    <td>
                        <div class="agent-name"><%= userName %></div>
                        <div class="agent-contact">
                            <i class="fas fa-envelope"></i> <%= email %><br>
                            <i class="fas fa-phone"></i> <%= phone %>
                        </div>
                    </td>

                    <td><%= vehicleType != null ? vehicleType : "Not specified" %></td>

                    <td><%= vehicleNumber != null ? vehicleNumber : "Not specified" %></td>

                    <td>
                        <%= createdTime != null
                            ? dateFormat.format(createdTime)
                            : "N/A" %>
                    </td>

                    <td>
                        <% if (isAvailable) { %>
                            <span class="availability available">Available</span>
                        <% } else { %>
                            <span class="availability unavailable">Unavailable</span>
                        <% } %>
                    </td>

                    <td>
                        <form class="status-form"
                            action="${pageContext.request.contextPath}/admin/delivery-management"
                            method="post">

                            <input type="hidden" name="action"
                                value="toggleAvailability">

                            <input type="hidden" name="deliveryAgentId"
                                value="<%= agentId %>">

                            <input type="hidden" name="isAvailable"
                                value="<%= !isAvailable %>">

                            <% if (isAvailable) { %>
                                <button type="submit" class="deactivate-btn">
                                    <i class="fas fa-ban"></i> Deactivate
                                </button>
                            <% } else { %>
                                <button type="submit" class="activate-btn">
                                    <i class="fas fa-check"></i> Activate
                                </button>
                            <% } %>

                        </form>
                    </td>

                </tr>

                <% } %>

            <% } else { %>

                <tr>
                    <td colspan="7" class="empty-delivery">
                        <i class="fas fa-motorcycle"></i>
                        <p>No delivery agents found.</p>
                    </td>
                </tr>

            <% } %>

            </tbody>

        </table>

    </div>

</div>

<script>
const searchInput = document.getElementById("agentSearch");
const filterInput = document.getElementById("availabilityFilter");
const agentRows = document.querySelectorAll(".agent-row");

function filterAgents() {

    const searchValue = searchInput.value.toLowerCase().trim();
    const selectedStatus = filterInput.value;

    agentRows.forEach(row => {

        const searchText = row.dataset.search;
        const status = row.dataset.status;

        const matchesSearch = searchText.includes(searchValue);

        const matchesStatus =
            selectedStatus === "all" || selectedStatus === status;

        row.style.display =
            matchesSearch && matchesStatus ? "" : "none";
    });
}

searchInput.addEventListener("input", filterAgents);
filterInput.addEventListener("change", filterAgents);
</script>

</body>
</html>
