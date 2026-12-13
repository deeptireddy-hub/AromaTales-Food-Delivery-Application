<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.aromatales.model.Payment" %>

<%
    List<Payment> payments =
        (List<Payment>) request.getAttribute("payments");

    if (payments == null) {
        payments = java.util.Collections.emptyList();
    }

    Integer totalPayments =
        (Integer) request.getAttribute("totalPayments");
    Integer successfulPayments =
        (Integer) request.getAttribute("successfulPayments");
    Integer pendingPayments =
        (Integer) request.getAttribute("pendingPayments");
    Integer failedPayments =
        (Integer) request.getAttribute("failedPayments");
    Integer refundedPayments =
        (Integer) request.getAttribute("refundedPayments");

    String message = (String) session.getAttribute("message");
    session.removeAttribute("message");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Payment Management | AromaTales</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/botanical.css">

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

    <style>
        .payment-management {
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

        .payment-stats {
            display: grid;
            grid-template-columns: repeat(5, minmax(140px, 1fr));
            gap: 18px;
            margin-bottom: 28px;
        }

        .payment-stat {
            background: #fff;
            border: 1px solid #eee3d9;
            border-radius: 14px;
            padding: 20px;
            box-shadow: 0 4px 15px rgba(80, 50, 30, 0.07);
        }

        .payment-stat h3 {
            color: #806d60;
            font-size: 13px;
            margin-bottom: 12px;
        }

        .payment-stat strong {
            color: #8A5F41;
            font-size: 27px;
        }

        .payment-toolbar {
            display: flex;
            flex-wrap: wrap;
            gap: 12px;
            margin-bottom: 20px;
        }

        .payment-toolbar input,
        .payment-toolbar select {
            padding: 12px 14px;
            border: 1px solid #d9c7b8;
            border-radius: 9px;
            background: #fff;
            font: inherit;
        }

        .payment-toolbar input {
            flex: 1;
            min-width: 220px;
        }

        .payment-table-wrapper {
            overflow-x: auto;
            background: #fff;
            border-radius: 14px;
            box-shadow: 0 4px 15px rgba(80, 50, 30, 0.07);
        }

        .payment-table {
            width: 100%;
            min-width: 950px;
            border-collapse: collapse;
        }

        .payment-table th,
        .payment-table td {
            padding: 15px;
            text-align: left;
            border-bottom: 1px solid #f0e7df;
        }

        .payment-table th {
            background: #f3e4c9;
            color: #68452f;
            font-size: 13px;
        }

        .payment-table td {
            font-size: 14px;
        }

        .payment-status {
            display: inline-block;
            padding: 7px 11px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: 700;
            white-space: nowrap;
        }

        .status-PENDING {
            background: #fff0c2;
            color: #8a6500;
        }

        .status-SUCCESS {
            background: #e0f1d6;
            color: #39752a;
        }

        .status-FAILED {
            background: #f9dddd;
            color: #a52e2e;
        }

        .status-REFUNDED {
            background: #e8e0ff;
            color: #6545a5;
        }

        .payment-status-form {
            display: flex;
            gap: 7px;
            align-items: center;
        }

        .payment-status-form select {
            padding: 8px;
            border: 1px solid #d9c7b8;
            border-radius: 7px;
            background: #fff;
        }

        .payment-status-form button {
            border: none;
            background: #8A5F41;
            color: white;
            padding: 9px 12px;
            border-radius: 7px;
            cursor: pointer;
        }

        .payment-status-form button:hover {
            background: #6f492f;
        }

        .empty-payments {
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

        @media (max-width: 1000px) {
            .payment-stats {
                grid-template-columns: repeat(3, 1fr);
            }
        }

        @media (max-width: 600px) {
            .payment-management {
                padding: 16px;
            }

            .payment-stats {
                grid-template-columns: repeat(2, 1fr);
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

<div class="payment-management">

    <div class="page-heading">
        <h1><i class="fas fa-credit-card"></i> Payment Management</h1>
        <p>Monitor transactions and payment records across AromaTales.</p>
    </div>

    <% if (message != null) { %>
        <div class="message">
            <i class="fas fa-circle-check"></i>
            <%= message %>
        </div>
    <% } %>

    <!-- Summary Cards -->
    <div class="payment-stats">

        <div class="payment-stat">
            <h3>Total Payments</h3>
            <strong><%= totalPayments != null ? totalPayments : 0 %></strong>
        </div>

        <div class="payment-stat">
            <h3>Successful</h3>
            <strong><%= successfulPayments != null ? successfulPayments : 0 %></strong>
        </div>

        <div class="payment-stat">
            <h3>Pending</h3>
            <strong><%= pendingPayments != null ? pendingPayments : 0 %></strong>
        </div>

        <div class="payment-stat">
            <h3>Failed</h3>
            <strong><%= failedPayments != null ? failedPayments : 0 %></strong>
        </div>

        <div class="payment-stat">
            <h3>Refunded</h3>
            <strong><%= refundedPayments != null ? refundedPayments : 0 %></strong>
        </div>

    </div>

    <!-- Search and Filters -->
    <div class="payment-toolbar">

        <input type="text"
               id="paymentSearch"
               placeholder="Search payment ID, order ID or transaction ID..."
               onkeyup="filterPayments()">

        <select id="statusFilter" onchange="filterPayments()">
            <option value="">All Statuses</option>
            <option value="PENDING">Pending</option>
            <option value="SUCCESS">Success</option>
            <option value="FAILED">Failed</option>
            <option value="REFUNDED">Refunded</option>
        </select>

        <select id="methodFilter" onchange="filterPayments()">
            <option value="">All Methods</option>
            <option value="UPI">UPI</option>
            <option value="CREDIT_CARD">Credit Card</option>
            <option value="DEBIT_CARD">Debit Card</option>
            <option value="NET_BANKING">Net Banking</option>
            <option value="WALLET">Wallet</option>
            <option value="COD">COD</option>
        </select>

    </div>

    <!-- Payments Table -->
    <div class="payment-table-wrapper">

        <table class="payment-table" id="paymentsTable">

            <thead>
                <tr>
                    <th>Payment ID</th>
                    <th>Order ID</th>
                    <th>Payment Method</th>
                    <th>Amount</th>
                    <th>Transaction ID</th>
                    <th>Payment Date</th>
                    <th>Status</th>
                    <th>Update Status</th>
                </tr>
            </thead>

            <tbody>

            <% if (payments.isEmpty()) { %>

                <tr>
                    <td colspan="8" class="empty-payments">
                        <i class="fas fa-wallet"></i>
                        <p>No payment records found.</p>
                    </td>
                </tr>

            <% } else {
                for (Payment payment : payments) {
                    String status = payment.getPaymentStatus();
                    if (status == null) status = "PENDING";

                    String method = payment.getPaymentMethod();
                    if (method == null) method = "";
            %>

                <tr data-status="<%= status %>"
                    data-method="<%= method %>">

                    <td>#<%= payment.getPaymentId() %></td>
                    <td>#<%= payment.getOrderId() %></td>

                    <td>
                        <%= method.replace("_", " ") %>
                    </td>

                    <td>
                        <strong>₹<%= String.format("%.2f", payment.getAmount()) %></strong>
                    </td>

                    <td>
                        <%= payment.getTransactionId() != null
                            ? payment.getTransactionId()
                            : "N/A" %>
                    </td>

                    <td>
                        <%= payment.getPaymentDate() != null
                            ? payment.getPaymentDate()
                            : "N/A" %>
                    </td>

                    <td>
                        <span class="payment-status status-<%= status %>">
                            <%= status %>
                        </span>
                    </td>

                    <td>
                        <form class="payment-status-form"
                              method="post"
                              action="${pageContext.request.contextPath}/admin/payment-management">

                            <input type="hidden"
                                   name="action"
                                   value="updateStatus">

                            <input type="hidden"
                                   name="paymentId"
                                   value="<%= payment.getPaymentId() %>">

                            <select name="paymentStatus" required>
                                <option value="PENDING"
                                    <%= "PENDING".equals(status) ? "selected" : "" %>>
                                    Pending
                                </option>

                                <option value="SUCCESS"
                                    <%= "SUCCESS".equals(status) ? "selected" : "" %>>
                                    Success
                                </option>

                                <option value="FAILED"
                                    <%= "FAILED".equals(status) ? "selected" : "" %>>
                                    Failed
                                </option>

                                <option value="REFUNDED"
                                    <%= "REFUNDED".equals(status) ? "selected" : "" %>>
                                    Refunded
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
function filterPayments() {

    const searchValue =
        document.getElementById("paymentSearch").value.toLowerCase();

    const selectedStatus =
        document.getElementById("statusFilter").value;

    const selectedMethod =
        document.getElementById("methodFilter").value;

    const rows =
        document.querySelectorAll("#paymentsTable tbody tr[data-status]");

    rows.forEach(row => {

        const rowText = row.innerText.toLowerCase();
        const rowStatus = row.dataset.status;
        const rowMethod = row.dataset.method;

        const matchesSearch = rowText.includes(searchValue);
        const matchesStatus =
            selectedStatus === "" || rowStatus === selectedStatus;
        const matchesMethod =
            selectedMethod === "" || rowMethod === selectedMethod;

        row.style.display =
            matchesSearch && matchesStatus && matchesMethod ? "" : "none";
    });
}
</script>

</body>
</html>
