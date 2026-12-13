
package com.aromatales.controllers;

import java.io.IOException;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.YearMonth;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

import com.aromatales.daoimplementation.DashboardDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/super-admin-dashboard")
public class SuperAdminDashboardServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private DashboardDAO dashboardDAO;

    @Override
    public void init() throws ServletException {
        dashboardDAO = new DashboardDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        // ==========================================
        // 1. SESSION VALIDATION
        // ==========================================

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("userId") == null) {

            response.sendRedirect(
                    request.getContextPath() + "/login.jsp"
            );
            return;
        }

        // ==========================================
        // 2. ROLE VALIDATION
        // ==========================================

        String role = (String) session.getAttribute("role");

        if (!"SUPER_ADMIN".equals(role)) {

            response.sendError(
                    HttpServletResponse.SC_FORBIDDEN,
                    "You are not authorized to access this dashboard."
            );
            return;
        }

        // ==========================================
        // 3. DASHBOARD STATISTICS
        // ==========================================

        Map<String, Integer> statistics =
                dashboardDAO.getDashboardStatistics();

        request.setAttribute("statistics", statistics);

        // ==========================================
        // 4. TOTAL REVENUE
        // ==========================================

        BigDecimal totalRevenue =
                dashboardDAO.getTotalRevenue();

        request.setAttribute("totalRevenue", totalRevenue);

        // ==========================================
        // 5. READ FILTER PARAMETERS
        // ==========================================

        String filterType = request.getParameter("filterType");

        String selectedMonth =
                request.getParameter("selectedMonth");

        String fromDate =
                request.getParameter("fromDate");

        String toDate =
                request.getParameter("toDate");

        Map<String, Integer> orderData;

        Map<String, BigDecimal> revenueData;

        String chartTitle;

        String revenueChartTitle;

        // ==========================================
        // 6. FILTER ORDERS AND REVENUE
        // ==========================================

        try {

            if ("month".equals(filterType) &&
                selectedMonth != null &&
                !selectedMonth.isBlank()) {

                YearMonth month = YearMonth.parse(selectedMonth);

                // Daily order counts
                orderData = dashboardDAO.getOrdersForMonth(
                        month.getYear(),
                        month.getMonthValue()
                );

                // Daily revenue
                revenueData = dashboardDAO.getRevenueForMonth(
                        month.getYear(),
                        month.getMonthValue()
                );

                chartTitle = "Orders for " + month;

                revenueChartTitle = "Revenue for " + month;

            } else if ("range".equals(filterType) &&
                       fromDate != null &&
                       !fromDate.isBlank() &&
                       toDate != null &&
                       !toDate.isBlank()) {

                LocalDate start = LocalDate.parse(fromDate);

                LocalDate end = LocalDate.parse(toDate);

                // Validate date range
                if (end.isBefore(start)) {

                    throw new IllegalArgumentException(
                            "To Date cannot be earlier than From Date."
                    );
                }

                // Maximum 366 days
                if (end.toEpochDay() - start.toEpochDay() > 365) {

                    throw new IllegalArgumentException(
                            "Please select a date range of at most 366 days."
                    );
                }

                // Daily order counts
                orderData = dashboardDAO.getOrdersForDateRange(
                        start,
                        end
                );

                // Daily revenue
                revenueData = dashboardDAO.getRevenueForDateRange(
                        start,
                        end
                );

                chartTitle =
                        "Orders from " + start + " to " + end;

                revenueChartTitle =
                        "Revenue from " + start + " to " + end;

            } else {

                // Default: Last 12 months

                orderData =
                        dashboardDAO.getMonthlyOrderCounts();

                revenueData =
                        dashboardDAO.getMonthlyRevenue();

                chartTitle = "Monthly Orders";

                revenueChartTitle = "Monthly Revenue";
            }

        } catch (RuntimeException e) {

            // Display filter error
            request.setAttribute(
                    "filterError",
                    e.getMessage()
            );

            // Fall back to default analytics
            orderData =
                    dashboardDAO.getMonthlyOrderCounts();

            revenueData =
                    dashboardDAO.getMonthlyRevenue();

            chartTitle = "Monthly Orders";

            revenueChartTitle = "Monthly Revenue";
        }

        // ==========================================
        // 7. PREPARE ORDERS CHART DATA
        // ==========================================

        List<String> orderLabels =
                new ArrayList<>(orderData.keySet());

        List<Integer> orderCounts =
                new ArrayList<>(orderData.values());

        request.setAttribute(
                "monthlyOrderLabels",
                orderLabels
        );

        request.setAttribute(
                "monthlyOrderCounts",
                orderCounts
        );

        request.setAttribute(
                "chartTitle",
                chartTitle
        );

        // ==========================================
        // 8. PREPARE REVENUE CHART DATA
        // ==========================================

        List<String> revenueLabels =
                new ArrayList<>(revenueData.keySet());

        List<BigDecimal> revenueAmounts =
                new ArrayList<>(revenueData.values());

        request.setAttribute(
                "revenueLabels",
                revenueLabels
        );

        request.setAttribute(
                "revenueAmounts",
                revenueAmounts
        );

        request.setAttribute(
                "revenueChartTitle",
                revenueChartTitle
        );

        // ==========================================
        // 9. PRESERVE FILTER VALUES
        // ==========================================

        request.setAttribute(
                "filterType",
                filterType == null ? "default" : filterType
        );

        request.setAttribute(
                "selectedMonth",
                selectedMonth
        );

        request.setAttribute(
                "fromDate",
                fromDate
        );

        request.setAttribute(
                "toDate",
                toDate
        );

        // ==========================================
        // 10. FORWARD TO DASHBOARD JSP
        // ==========================================

        request.getRequestDispatcher(
                "/WEB-INF/views/super-admin-dashboard.jsp"
        ).forward(request, response);
    }
}
