
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%@ page import="java.util.List" %>
<%@ page import="java.math.BigDecimal" %>

<%!
    private String jsonEscape(String value) {
        if (value == null) {
            return "";
        }

        return value.replace("\\", "\\\\")
                    .replace("\"", "\\\"")
                    .replace("\n", "\\n")
                    .replace("\r", "\\r")
                    .replace("\t", "\\t")
                    .replace("<", "\\u003c")
                    .replace(">", "\\u003e")
                    .replace("&", "\\u0026");
    }

    private String buildStringJson(List<String> values) {
        StringBuilder json = new StringBuilder("[");

        if (values != null) {
            for (int i = 0; i < values.size(); i++) {
                if (i > 0) {
                    json.append(",");
                }

                json.append("\"")
                    .append(jsonEscape(values.get(i)))
                    .append("\"");
            }
        }

        return json.append("]").toString();
    }

    private String buildNumberJson(List<? extends Number> values) {
        StringBuilder json = new StringBuilder("[");

        if (values != null) {
            for (int i = 0; i < values.size(); i++) {
                if (i > 0) {
                    json.append(",");
                }

                Number number = values.get(i);
                json.append(number == null ? "0" : number.toString());
            }
        }

        return json.append("]").toString();
    }

    private String htmlEscape(String value) {
        if (value == null) {
            return "";
        }

        return value.replace("&", "&amp;")
                    .replace("<", "&lt;")
                    .replace(">", "&gt;")
                    .replace("\"", "&quot;")
                    .replace("'", "&#39;");
    }
%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
        content="width=device-width, initial-scale=1.0">

    <title>AromaTales | Super Admin Dashboard</title>

    <!-- CSS Files -->
    <link rel="stylesheet"
        href="${pageContext.request.contextPath}/super-admin-dashboard.css">

    <link rel="stylesheet"
        href="${pageContext.request.contextPath}/botanical.css">

    <!-- Google Fonts -->
    <link rel="preconnect"
        href="https://fonts.googleapis.com">

    <link rel="preconnect"
        href="https://fonts.gstatic.com" crossorigin>

    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@500;600;700&display=swap"
        rel="stylesheet">

    <!-- Font Awesome -->
    <link rel="stylesheet"
        href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css">

    <!-- Chart.js -->
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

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


    <!-- Navigation -->
    <header class="navbar">

        <a href="${pageContext.request.contextPath}/super-admin-dashboard"
            class="logo">

            <i class="fa-solid fa-leaf"></i>

            <span>
                Aroma<span class="logo-highlight">Tales</span>
            </span>

        </a>


        <nav class="nav-links">

            <a href="${pageContext.request.contextPath}/super-admin-dashboard"
                class="active">
                Dashboard
            </a>

            <a href="#management">Management</a>

            <a href="#overview">Overview</a>

            <a href="#analytics">Analytics</a>

            <a href="#revenue">Revenue</a>

            <a href="${pageContext.request.contextPath}/logout">

                <i class="fa-solid fa-right-from-bracket"></i>
                Logout

            </a>

        </nav>

    </header>


    <main>

        <!-- Welcome Section -->
        <section class="welcome-section">

            <div class="welcome-content">

                <p class="section-subtitle">
                    AROMATALES ADMINISTRATION
                </p>

                <h1>
                    Welcome back,<br>
                    <span>Super Admin!</span>
                </h1>

                <p class="welcome-description">

                    A little overview of everything happening at AromaTales.

                    Manage your platform and keep every flavor's story going.

                </p>

                <a href="#management" class="primary-btn">

                    Explore Management

                    <i class="fa-solid fa-arrow-right"></i>

                </a>

            </div>


            <div class="welcome-visual">

                <div class="welcome-icon">

                    <i class="fa-solid fa-leaf"></i>

                </div>

                <div class="welcome-decoration decoration-one"></div>

                <div class="welcome-decoration decoration-two"></div>

            </div>

        </section>


        <!-- Dashboard Overview -->
        <section class="dashboard-section" id="overview">

            <div class="section-heading">

                <div>

                    <p class="section-subtitle">
                        YOUR PLATFORM AT A GLANCE
                    </p>

                    <h2>Dashboard Overview</h2>

                    <p class="section-description">

                        Monitor the important areas of your food delivery platform.

                    </p>

                </div>


                <span class="overview-label">

                    <i class="fa-solid fa-chart-line"></i>

                    Platform Overview

                </span>

            </div>


            <div class="stats-container">

                <!-- Total Users -->
                <div class="stat-card">

                    <div class="stat-icon users-icon">

                        <i class="fa-solid fa-users"></i>

                    </div>

                    <div class="stat-info">

                        <p>Total Users</p>

                        <h3>${statistics.totalUsers}</h3>

                        <span>Registered customers</span>

                    </div>

                </div>


                <!-- Total Restaurants -->
                <div class="stat-card">

                    <div class="stat-icon restaurant-icon">

                        <i class="fa-solid fa-utensils"></i>

                    </div>

                    <div class="stat-info">

                        <p>Total Restaurants</p>

                        <h3>${statistics.totalRestaurants}</h3>

                        <span>Platform restaurants</span>

                    </div>

                </div>


                <!-- Total Orders -->
                <div class="stat-card">

                    <div class="stat-icon orders-icon">

                        <i class="fa-solid fa-bag-shopping"></i>

                    </div>

                    <div class="stat-info">

                        <p>Total Orders</p>

                        <h3>${statistics.totalOrders}</h3>

                        <span>Orders placed</span>

                    </div>

                </div>


                <!-- Delivery Agents -->
                <div class="stat-card">

                    <div class="stat-icon delivery-icon">

                        <i class="fa-solid fa-motorcycle"></i>

                    </div>

                    <div class="stat-info">

                        <p>Delivery Agents</p>

                        <h3>${statistics.totalDeliveryAgents}</h3>

                        <span>Registered agents</span>

                    </div>

                </div>

            </div>

        </section>



        <!-- Orders Analytics -->
        <section class="dashboard-section analytics-section"
            id="analytics">

            <div class="section-heading">

                <div>

                    <p class="section-subtitle">
                        TRACK PLATFORM PERFORMANCE
                    </p>

                    <h2>Orders Analytics</h2>

                    <p class="section-description">

                        Analyse order activity across all restaurants.

                    </p>

                </div>


                <span class="overview-label">

                    <i class="fa-solid fa-chart-column"></i>

                    Order Statistics

                </span>

            </div>


            <div class="analytics-card">

                <!-- Analytics Header -->
                <div class="analytics-header">

                    <div>

                        <h3>
                            <%= request.getAttribute("chartTitle") != null
                                ? htmlEscape(request.getAttribute("chartTitle").toString())
                                : "Orders Overview" %>
                        </h3>

                        <p>
                            Number of orders received during the selected period
                        </p>

                    </div>

                </div>


                <!-- Analytics Filters -->
                <form class="analytics-filters"
                    action="${pageContext.request.contextPath}/super-admin-dashboard#analytics"
                    method="get">


                    <div class="filter-group">

                        <label for="filterType">
                            Filter By
                        </label>

                        <select name="filterType" id="filterType">

                            <option value="default"
                                ${filterType == 'default' ? 'selected' : ''}>
                                Last 12 Months
                            </option>

                            <option value="month"
                                ${filterType == 'month' ? 'selected' : ''}>
                                Select Month
                            </option>

                            <option value="range"
                                ${filterType == 'range' ? 'selected' : ''}>
                                Custom Date Range
                            </option>

                        </select>

                    </div>


                    <div class="filter-group" id="monthFilter">

                        <label for="selectedMonth">
                            Select Month
                        </label>

                        <input type="month"
                            name="selectedMonth"
                            id="selectedMonth"
                            value="<%= request.getAttribute("selectedMonth") != null
                                ? htmlEscape(request.getAttribute("selectedMonth").toString())
                                : "" %>">

                    </div>


                    <div class="filter-group" id="fromDateFilter">

                        <label for="fromDate">
                            From Date
                        </label>

                        <input type="date"
                            name="fromDate"
                            id="fromDate"
                            value="<%= request.getAttribute("fromDate") != null
                                ? htmlEscape(request.getAttribute("fromDate").toString())
                                : "" %>">

                    </div>


                    <div class="filter-group" id="toDateFilter">

                        <label for="toDate">
                            To Date
                        </label>

                        <input type="date"
                            name="toDate"
                            id="toDate"
                            value="<%= request.getAttribute("toDate") != null
                                ? htmlEscape(request.getAttribute("toDate").toString())
                                : "" %>">

                    </div>


                    <div class="filter-actions">

                        <button type="submit" class="filter-btn">

                            <i class="fa-solid fa-filter"></i>

                            Apply Filter

                        </button>


                        <a href="${pageContext.request.contextPath}/super-admin-dashboard#analytics"
                            class="reset-filter-btn">

                            <i class="fa-solid fa-rotate-left"></i>

                            Reset

                        </a>

                    </div>

                </form>


                <!-- Filter Error -->
                <%
                    String filterError =
                        (String) request.getAttribute("filterError");

                    if (filterError != null) {
                %>

                    <p class="filter-error">

                        <i class="fa-solid fa-circle-exclamation"></i>

                        <%= htmlEscape(filterError) %>

                    </p>

                <%
                    }
                %>


                <!-- Orders Chart -->
                <div class="chart-container">

                    <canvas id="ordersChart"></canvas>

                </div>


                <p class="chart-note">

                    <i class="fa-solid fa-circle-info"></i>

                    This graph displays order counts retrieved from the database.

                </p>

            </div>

        </section>



        <!-- Revenue Analytics -->
        <section class="dashboard-section revenue-section"
            id="revenue">

            <div class="section-heading">

                <div>

                    <p class="section-subtitle">
                        BUSINESS PERFORMANCE
                    </p>

                    <h2>Revenue Overview</h2>

                    <p class="section-description">

                        Monitor revenue generated through successful transactions.

                    </p>

                </div>


                <span class="overview-label">

                    <i class="fa-solid fa-indian-rupee-sign"></i>

                    Revenue Statistics

                </span>

            </div>


            <!-- Total Revenue Card -->
            <div class="stats-container">

                <div class="stat-card revenue-stat-card">

                    <div class="stat-icon revenue-icon">

                        <i class="fa-solid fa-indian-rupee-sign"></i>

                    </div>


                    <div class="stat-info">

                        <p>Total Revenue</p>

                        <h3>

                            ₹ <%= request.getAttribute("totalRevenue") != null
                                ? request.getAttribute("totalRevenue")
                                : "0.00" %>

                        </h3>

                        <span>Revenue from successful payments</span>

                    </div>

                </div>

            </div>


            <!-- Revenue Chart Card -->
            <div class="analytics-card revenue-chart-card">

                <div class="analytics-header">

                    <div>

                        <h3>

                            <%= request.getAttribute("revenueChartTitle") != null
                                ? htmlEscape(request.getAttribute("revenueChartTitle").toString())
                                : "Monthly Revenue" %>

                        </h3>

                        <p>
                            Revenue generated during the selected period
                        </p>

                    </div>

                </div>


                <div class="chart-container">

                    <canvas id="revenueChart"></canvas>

                </div>


                <p class="chart-note">

                    <i class="fa-solid fa-circle-info"></i>

                    Only successful payment transactions are included in revenue.

                </p>

            </div>


            <!-- Revenue Information -->
            <div class="revenue-info-card">

                <div class="management-icon">

                    <i class="fa-solid fa-circle-info"></i>

                </div>

                <div>

                    <h3>How is revenue calculated?</h3>

                    <p>

                        Revenue is calculated using successful payment
                        transactions. Pending and failed payments are
                        excluded from the total revenue.

                    </p>

                </div>

            </div>

        </section>



        <!-- Management Section -->
        <section class="management-section" id="management">

            <div class="section-heading">

                <div>

                    <p class="section-subtitle">
                        COMPLETE PLATFORM CONTROL
                    </p>

                    <h2>Manage AromaTales</h2>

                    <p class="section-description">

                        Manage and monitor every important part of your platform.

                    </p>

                </div>

            </div>


            <div class="management-container">


                <!-- Restaurant Management -->
                <div class="management-card">

                    <div class="management-icon">

                        <i class="fa-solid fa-store"></i>

                    </div>

                    <h3>Restaurant Management</h3>

                    <p>

                        Add, view, edit and deactivate restaurants.
                        Manage restaurant menus and food items.

                    </p>

                    <a href="${pageContext.request.contextPath}/admin/restaurant-management"
   class="management-link">
    Manage Restaurants <i class="fas fa-arrow-right"></i>
</a>

                </div>



                <!-- Customer Management -->
                <div class="management-card">

                    <div class="management-icon">

                        <i class="fa-solid fa-users"></i>

                    </div>

                    <h3>Customer Management</h3>

                    <p>

                        View customer details, add customers
                        and manage customer accounts.

                    </p>

                    <a href="${pageContext.request.contextPath}/admin/customer-management"
   class="management-link">
    Manage Customers
    <i class="fas fa-arrow-right"></i>
</a>

                </div>



                <!-- Order Management -->
                <div class="management-card">

                    <div class="management-icon">

                        <i class="fa-solid fa-receipt"></i>

                    </div>

                    <h3>Order Management</h3>

                    <p>

                        View orders from all restaurants,
                        track order status and filter orders by date.

                    </p>

                    <a href="${pageContext.request.contextPath}/admin/order-management"
   class="management-link">
    Manage Orders <i class="fas fa-arrow-right"></i>
</a>

                </div>



                <!-- Payment Management -->
                <div class="management-card">

                    <div class="management-icon">

                        <i class="fa-solid fa-credit-card"></i>

                    </div>

                    <h3>Payment Management</h3>

                    <p>

                        Monitor customer transactions,
                        payment methods and payment statuses.

                    </p>

                    <a href="${pageContext.request.contextPath}/admin/payment-management"
   class="management-link">
    Manage Payments <i class="fas fa-arrow-right"></i>
</a>

                </div>



                <!-- Delivery Agent Management -->
                <div class="management-card">

                    <div class="management-icon">

                        <i class="fa-solid fa-motorcycle"></i>

                    </div>

                    <h3>Delivery Agent Management</h3>

                    <p>

                        View and manage delivery agents
                        and monitor their availability.

                    </p>

                    <a href="${pageContext.request.contextPath}/admin/delivery-management"
   class="management-link">
    Manage Delivery Agents
    <i class="fas fa-arrow-right"></i>
</a>

                </div>


            </div>

        </section>

    </main>



    <!-- Footer -->
    <footer class="footer">

        <h2>AromaTales</h2>

        <p>Every flavor has a story!</p>

        <p class="copyright">

            &copy; 2026 AromaTales. All rights reserved.

        </p>

    </footer>



    <!-- Chart Data from Servlet -->
    <%

        List<String> monthlyLabels =
            (List<String>) request.getAttribute("monthlyOrderLabels");

        List<Integer> monthlyCounts =
            (List<Integer>) request.getAttribute("monthlyOrderCounts");

        List<String> revenueLabels =
            (List<String>) request.getAttribute("revenueLabels");

        List<BigDecimal> revenueAmounts =
            (List<BigDecimal>) request.getAttribute("revenueAmounts");


        String orderLabelsJson =
            buildStringJson(monthlyLabels);

        String orderCountsJson =
            buildNumberJson(monthlyCounts);

        String revenueLabelsJson =
            buildStringJson(revenueLabels);

        String revenueAmountsJson =
            buildNumberJson(revenueAmounts);

    %>



    <!-- Filter and Chart Scripts -->
    <script>

        // =========================================
        // FILTER ELEMENTS
        // =========================================

        const filterType =
            document.getElementById("filterType");

        const monthFilter =
            document.getElementById("monthFilter");

        const fromDateFilter =
            document.getElementById("fromDateFilter");

        const toDateFilter =
            document.getElementById("toDateFilter");

        const fromInput =
            document.getElementById("fromDate");

        const toInput =
            document.getElementById("toDate");


        // =========================================
        // SHOW RELEVANT FILTER FIELDS
        // =========================================

        function updateFilterFields() {

            const selectedFilter = filterType.value;

            monthFilter.style.display =
                selectedFilter === "month" ? "flex" : "none";

            fromDateFilter.style.display =
                selectedFilter === "range" ? "flex" : "none";

            toDateFilter.style.display =
                selectedFilter === "range" ? "flex" : "none";
        }


        filterType.addEventListener(
            "change",
            updateFilterFields
        );

        updateFilterFields();


        // =========================================
        // DATE RANGE VALIDATION
        // =========================================

        fromInput.addEventListener("change", function() {

            toInput.min = fromInput.value;

            if (toInput.value &&
                toInput.value < fromInput.value) {

                toInput.value = "";
            }

        });


        // =========================================
        // ORDERS CHART DATA
        // =========================================

        const orderLabels =
            <%= orderLabelsJson %>;

        const orderCounts =
            <%= orderCountsJson %>;


        // =========================================
        // REVENUE CHART DATA
        // =========================================

        const revenueLabels =
            <%= revenueLabelsJson %>;

        const revenueAmounts =
            <%= revenueAmountsJson %>;


        // =========================================
        // ORDERS CHART
        // =========================================

        const ordersCanvas =
            document.getElementById("ordersChart");

        if (ordersCanvas && typeof Chart !== "undefined") {

            new Chart(ordersCanvas, {

                type: "bar",

                data: {

                    labels: orderLabels,

                    datasets: [{

                        label: "Total Orders",

                        data: orderCounts,

                        backgroundColor:
                            "rgba(138, 95, 65, 0.75)",

                        borderColor: "#8A5F41",

                        borderWidth: 1,

                        borderRadius: 8,

                        maxBarThickness: 45

                    }]

                },

                options: {

                    responsive: true,

                    maintainAspectRatio: false,

                    plugins: {

                        legend: {

                            display: true,

                            labels: {

                                color: "#49382C",

                                font: {
                                    family: "DM Sans"
                                }

                            }

                        }

                    },

                    scales: {

                        x: {

                            grid: {
                                display: false
                            },

                            ticks: {
                                color: "#82786F"
                            }

                        },

                        y: {

                            beginAtZero: true,

                            ticks: {

                                precision: 0,

                                color: "#82786F"

                            },

                            grid: {

                                color:
                                    "rgba(138, 95, 65, 0.10)"

                            }

                        }

                    }

                }

            });

        }


        // =========================================
        // REVENUE CHART
        // =========================================

        const revenueCanvas =
            document.getElementById("revenueChart");

        if (revenueCanvas && typeof Chart !== "undefined") {

            new Chart(revenueCanvas, {

                type: "line",

                data: {

                    labels: revenueLabels,

                    datasets: [{

                        label: "Revenue (₹)",

                        data: revenueAmounts,

                        backgroundColor:
                            "rgba(204, 214, 127, 0.30)",

                        borderColor: "#8A5F41",

                        borderWidth: 3,

                        fill: true,

                        tension: 0.35,

                        pointBackgroundColor: "#A77F60",

                        pointBorderColor: "#8A5F41",

                        pointRadius: 5,

                        pointHoverRadius: 7

                    }]

                },

                options: {

                    responsive: true,

                    maintainAspectRatio: false,

                    plugins: {

                        legend: {

                            display: true,

                            labels: {

                                color: "#49382C",

                                font: {
                                    family: "DM Sans"
                                }

                            }

                        },

                        tooltip: {

                            callbacks: {

                                label: function(context) {

                                    return "Revenue: ₹" +
                                        Number(context.raw)
                                            .toLocaleString("en-IN");

                                }

                            }

                        }

                    },

                    scales: {

                        x: {

                            grid: {
                                display: false
                            },

                            ticks: {
                                color: "#82786F"
                            }

                        },

                        y: {

                            beginAtZero: true,

                            ticks: {

                                color: "#82786F",

                                callback: function(value) {

                                    return "₹" +
                                        Number(value)
                                            .toLocaleString("en-IN");

                                }

                            },

                            grid: {

                                color:
                                    "rgba(138, 95, 65, 0.10)"

                            }

                        }

                    }

                }

            });

        }


    </script>

</body>

</html>
