
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.aromatales.model.User" %>

<%!
    private String escapeHtml(String value) {
        if (value == null) return "";
        return value.replace("&", "&amp;")
                    .replace("<", "&lt;")
                    .replace(">", "&gt;")
                    .replace("\"", "&quot;")
                    .replace("'", "&#39;");
    }
%>

<%
    List<User> customers =
        (List<User>) request.getAttribute("customers");

    String message = (String) session.getAttribute("message");
    session.removeAttribute("message");

    String contextPath = request.getContextPath();
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Customer Management | AromaTales</title>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@500;600;700&display=swap" rel="stylesheet">

<link rel="stylesheet"
 href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<link rel="stylesheet"
 href="<%= contextPath %>/botanical.css">

<style>
:root {
    --brown: #8A5F41;
    --brown-light: #A77F60;
    --cream: #F3E4C9;
    --green: #CCD67F;
    --dark: #35251C;
    --muted: #81766D;
    --border: #E9DED0;
}

* {
    box-sizing: border-box;
}

body {
    margin: 0;
    font-family: 'DM Sans', sans-serif;
    background: #FAF7F2;
    color: var(--dark);
}

.customer-page {
    width: 100%;
    padding: 30px 35px 50px;
}

.page-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 15px;
    margin-bottom: 25px;
}

.page-header h1 {
    font-family: 'Playfair Display', serif;
    color: var(--brown);
    font-size: 30px;
    margin: 0 0 6px;
}

.page-header p {
    color: var(--muted);
    margin: 0;
    font-size: 14px;
}

.customer-summary {
    display: grid;
    grid-template-columns: repeat(3, minmax(0, 1fr));
    gap: 18px;
    margin-bottom: 25px;
}

.summary-card {
    background: white;
    border: 1px solid var(--border);
    border-radius: 12px;
    padding: 20px;
}

.summary-card i {
    color: var(--brown-light);
    font-size: 21px;
    margin-bottom: 12px;
}

.summary-card h2 {
    font-size: 25px;
    margin: 0 0 5px;
}

.summary-card p {
    color: var(--muted);
    font-size: 13px;
    margin: 0;
}

.message {
    background: #EDF3D9;
    color: #52621E;
    padding: 13px 16px;
    border-radius: 8px;
    margin-bottom: 20px;
    font-size: 14px;
}

.toolbar {
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 15px;
    margin-bottom: 20px;
}

.search-box {
    display: flex;
    align-items: center;
    gap: 10px;
    width: min(100%, 360px);
    background: white;
    border: 1px solid var(--border);
    border-radius: 9px;
    padding: 11px 14px;
}

.search-box i {
    color: var(--muted);
}

.search-box input {
    border: none;
    outline: none;
    width: 100%;
    font-family: inherit;
    font-size: 14px;
}

.customer-count {
    color: var(--muted);
    font-size: 14px;
}

.table-card {
    background: white;
    border: 1px solid var(--border);
    border-radius: 13px;
    overflow-x: auto;
}

table {
    width: 100%;
    min-width: 850px;
    border-collapse: collapse;
}

thead {
    background: #F7EFE4;
}

th, td {
    padding: 16px 14px;
    text-align: left;
    border-bottom: 1px solid #F0E9E0;
    font-size: 13px;
}

th {
    color: var(--brown);
    font-weight: 700;
}

td {
    color: #51443B;
}

.customer-name {
    font-weight: 700;
    color: var(--dark);
}

.customer-email {
    color: var(--muted);
}

.status {
    display: inline-block;
    padding: 6px 11px;
    border-radius: 20px;
    font-size: 11px;
    font-weight: 700;
}

.active {
    background: #EDF3D9;
    color: #53641D;
}

.inactive {
    background: #FBE7E4;
    color: #A13C34;
}

.action-buttons {
    display: flex;
    align-items: center;
    gap: 8px;
}

.small-btn {
    border: none;
    padding: 8px 11px;
    border-radius: 7px;
    cursor: pointer;
    font-size: 12px;
    font-family: inherit;
    font-weight: 600;
}

.edit-btn {
    background: var(--cream);
    color: #70482F;
}

.toggle-btn {
    background: #EDF3D9;
    color: #53641D;
}

.deactivate-btn {
    background: #FBE7E4;
    color: #A13C34;
}

.empty-row {
    text-align: center;
    padding: 35px;
    color: var(--muted);
}

.modal {
    display: none;
    position: fixed;
    inset: 0;
    background: rgba(35, 25, 19, 0.55);
    z-index: 1000;
    justify-content: center;
    align-items: center;
    padding: 20px;
}

.modal-content {
    background: white;
    width: 100%;
    max-width: 520px;
    border-radius: 15px;
    padding: 28px;
}

.modal-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 22px;
}

.modal-header h2 {
    font-family: 'Playfair Display', serif;
    color: var(--brown);
    margin: 0;
}

.close-btn {
    border: none;
    background: none;
    font-size: 23px;
    cursor: pointer;
    color: var(--muted);
}

.form-group {
    display: flex;
    flex-direction: column;
    gap: 7px;
    margin-bottom: 16px;
}

.form-group label {
    font-size: 13px;
    font-weight: 700;
    color: var(--brown);
}

.form-group input {
    padding: 12px;
    border: 1px solid var(--border);
    border-radius: 8px;
    outline: none;
    font-family: inherit;
}

.form-group input:focus {
    border-color: var(--brown-light);
}

.modal-actions {
    display: flex;
    justify-content: flex-end;
    gap: 10px;
    margin-top: 20px;
}

.primary-btn {
    border: none;
    background: var(--brown);
    color: white;
    padding: 11px 17px;
    border-radius: 8px;
    cursor: pointer;
    font-family: inherit;
    font-weight: 600;
}

.cancel-btn {
    border: 1px solid var(--border);
    background: white;
    color: var(--muted);
    padding: 11px 17px;
    border-radius: 8px;
    cursor: pointer;
    font-family: inherit;
}

@media(max-width: 700px) {
    .customer-page {
        padding: 20px 14px;
    }

    .customer-summary {
        grid-template-columns: 1fr;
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

<div class="customer-page">

    <!-- PAGE HEADER -->
    <div class="page-header">
        <div>
            <h1>Customer Management</h1>
            <p>Manage AromaTales registered customers.</p>
        </div>
    </div>

    <% if (message != null) { %>
        <div class="message">
            <i class="fas fa-circle-check"></i>
            <%= escapeHtml(message) %>
        </div>
    <% } %>

    <%
        int totalCustomers = customers == null ? 0 : customers.size();
        int activeCustomers = 0;
        int inactiveCustomers = 0;

        if (customers != null) {
            for (User customer : customers) {
                if (customer.isActive()) {
                    activeCustomers++;
                } else {
                    inactiveCustomers++;
                }
            }
        }
    %>

    <!-- SUMMARY CARDS -->
    <div class="customer-summary">

        <div class="summary-card">
            <i class="fas fa-users"></i>
            <h2><%= totalCustomers %></h2>
            <p>Total Customers</p>
        </div>

        <div class="summary-card">
            <i class="fas fa-user-check"></i>
            <h2><%= activeCustomers %></h2>
            <p>Active Customers</p>
        </div>

        <div class="summary-card">
            <i class="fas fa-user-slash"></i>
            <h2><%= inactiveCustomers %></h2>
            <p>Inactive Customers</p>
        </div>

    </div>

    <!-- SEARCH -->
    <div class="toolbar">

        <div class="search-box">
            <i class="fas fa-search"></i>
            <input type="text"
                   id="customerSearch"
                   placeholder="Search by name, email or phone..."
                   onkeyup="searchCustomers()">
        </div>

        <div class="customer-count">
            Showing <strong><%= totalCustomers %></strong> customers
        </div>

    </div>

    <!-- CUSTOMER TABLE -->
    <div class="table-card">

        <table id="customerTable">

            <thead>
                <tr>
                    <th>ID</th>
                    <th>Customer Name</th>
                    <th>Email</th>
                    <th>Phone</th>
                    <th>Joined Date</th>
                    <th>Status</th>
                    <th>Actions</th>
                </tr>
            </thead>

            <tbody>

            <% if (customers != null && !customers.isEmpty()) {
                for (User customer : customers) { %>

                <tr>

                    <td><%= customer.getUserId() %></td>

                    <td class="customer-name">
                        <%= escapeHtml(customer.getUserName()) %>
                    </td>

                    <td class="customer-email">
                        <%= escapeHtml(customer.getEmail()) %>
                    </td>

                    <td>
                        <%= escapeHtml(customer.getPhone()) %>
                    </td>

                    <td>
                        <%= customer.getCreatedTime() == null
                                ? "N/A"
                                : customer.getCreatedTime() %>
                    </td>

                    <td>
                        <% if (customer.isActive()) { %>
                            <span class="status active">Active</span>
                        <% } else { %>
                            <span class="status inactive">Inactive</span>
                        <% } %>
                    </td>

                    <td>
                        <div class="action-buttons">

                            <button type="button"
                                class="small-btn edit-btn"
                                data-id="<%= customer.getUserId() %>"
                                data-name="<%= escapeHtml(customer.getUserName()) %>"
                                data-email="<%= escapeHtml(customer.getEmail()) %>"
                                data-phone="<%= escapeHtml(customer.getPhone()) %>"
                                onclick="openEditModal(this)">
                                <i class="fas fa-pen"></i> Edit
                            </button>

                            <form
                                action="<%= contextPath %>/admin/customer-management"
                                method="post">

                                <input type="hidden"
                                       name="action"
                                       value="toggleStatus">

                                <input type="hidden"
                                       name="userId"
                                       value="<%= customer.getUserId() %>">

                                <input type="hidden"
                                       name="active"
                                       value="<%= !customer.isActive() %>">

                                <% if (customer.isActive()) { %>
                                    <button type="submit"
                                        class="small-btn deactivate-btn">
                                        Deactivate
                                    </button>
                                <% } else { %>
                                    <button type="submit"
                                        class="small-btn toggle-btn">
                                        Activate
                                    </button>
                                <% } %>

                            </form>

                        </div>
                    </td>

                </tr>

            <%  }
               } else { %>

                <tr>
                    <td colspan="7" class="empty-row">
                        <i class="fas fa-users"></i>
                        <p>No customers found.</p>
                    </td>
                </tr>

            <% } %>

            </tbody>
        </table>

    </div>

</div>


<!-- EDIT CUSTOMER MODAL -->
<div class="modal" id="editModal">

    <div class="modal-content">

        <div class="modal-header">
            <h2>Edit Customer</h2>

            <button type="button"
                    class="close-btn"
                    onclick="closeModal()">
                &times;
            </button>
        </div>

        <form action="<%= contextPath %>/admin/customer-management"
              method="post">

            <input type="hidden" name="action" value="update">

            <input type="hidden" name="userId" id="editUserId">

            <div class="form-group">
                <label>Customer Name</label>
                <input type="text"
                       name="userName"
                       id="editUserName"
                       required>
            </div>

            <div class="form-group">
                <label>Email Address</label>
                <input type="email"
                       name="email"
                       id="editEmail"
                       required>
            </div>

            <div class="form-group">
                <label>Phone Number</label>
                <input type="text"
                       name="phone"
                       id="editPhone"
                       required>
            </div>

            <div class="modal-actions">

                <button type="button"
                        class="cancel-btn"
                        onclick="closeModal()">
                    Cancel
                </button>

                <button type="submit" class="primary-btn">
                    Save Changes
                </button>

            </div>

        </form>

    </div>

</div>


<script>

function searchCustomers() {

    let input = document.getElementById("customerSearch")
                     .value.toLowerCase();

    let rows = document.querySelectorAll(
        "#customerTable tbody tr"
    );

    rows.forEach(function(row) {

        let text = row.innerText.toLowerCase();

        row.style.display =
            text.includes(input) ? "" : "none";

    });
}


function openEditModal(button) {

    document.getElementById("editUserId").value =
        button.dataset.id;

    document.getElementById("editUserName").value =
        button.dataset.name;

    document.getElementById("editEmail").value =
        button.dataset.email;

    document.getElementById("editPhone").value =
        button.dataset.phone;

    document.getElementById("editModal").style.display =
        "flex";
}


function closeModal() {

    document.getElementById("editModal").style.display =
        "none";
}


window.onclick = function(event) {

    let modal = document.getElementById("editModal");

    if (event.target === modal) {
        closeModal();
    }

};

</script>

</body>
</html>
