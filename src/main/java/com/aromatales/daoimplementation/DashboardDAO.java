
package com.aromatales.daoimplementation;

import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.LocalDate;
import java.time.YearMonth;
import java.time.format.DateTimeFormatter;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.Map;

import com.aromatales.utility.DBConnection;

public class DashboardDAO {

    private static final DateTimeFormatter KEY_FORMAT =
            DateTimeFormatter.ofPattern("yyyy-MM-dd");

    private static final DateTimeFormatter LABEL_FORMAT =
            DateTimeFormatter.ofPattern("dd MMM");

    private static final DateTimeFormatter REVENUE_LABEL_FORMAT =
            DateTimeFormatter.ofPattern("dd MMM yyyy");

    // ==========================================
    // DASHBOARD STATISTICS
    // ==========================================

    public Map<String, Integer> getDashboardStatistics() {

        Map<String, Integer> statistics = new HashMap<>();

        String[] queries = {
            "SELECT COUNT(*) FROM users",
            "SELECT COUNT(*) FROM restaurants",
            "SELECT COUNT(*) FROM orders",
            "SELECT COUNT(*) FROM delivery_agents"
        };

        String[] keys = {
            "totalUsers",
            "totalRestaurants",
            "totalOrders",
            "totalDeliveryAgents"
        };

        try (Connection connection = DBConnection.getConnection()) {

            for (int i = 0; i < queries.length; i++) {

                try (PreparedStatement statement =
                        connection.prepareStatement(queries[i]);

                     ResultSet resultSet = statement.executeQuery()) {

                    if (resultSet.next()) {
                        statistics.put(keys[i], resultSet.getInt(1));
                    }
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return statistics;
    }

    // ==========================================
    // ORDERS ANALYTICS
    // ==========================================

    // Default: Last 12 months order counts

    public Map<String, Integer> getMonthlyOrderCounts() {

        Map<String, Integer> result = new LinkedHashMap<>();

        YearMonth currentMonth = YearMonth.now();
        YearMonth startMonth = currentMonth.minusMonths(11);

        DateTimeFormatter keyFormatter =
                DateTimeFormatter.ofPattern("yyyy-MM");

        DateTimeFormatter labelFormatter =
                DateTimeFormatter.ofPattern("MMM yyyy");

        for (int i = 0; i < 12; i++) {

            YearMonth month = startMonth.plusMonths(i);

            result.put(month.format(keyFormatter), 0);
        }

        String sql =
                "SELECT DATE_FORMAT(ordered_time, '%Y-%m') AS month_key, " +
                "COUNT(*) AS total_orders " +
                "FROM orders " +
                "WHERE ordered_time IS NOT NULL " +
                "GROUP BY DATE_FORMAT(ordered_time, '%Y-%m') " +
                "ORDER BY month_key";

        try (Connection connection = DBConnection.getConnection();

             PreparedStatement statement =
                     connection.prepareStatement(sql);

             ResultSet rs = statement.executeQuery()) {

            while (rs.next()) {

                String key = rs.getString("month_key");

                if (result.containsKey(key)) {
                    result.put(key, rs.getInt("total_orders"));
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        Map<String, Integer> displayData = new LinkedHashMap<>();

        for (Map.Entry<String, Integer> entry : result.entrySet()) {

            YearMonth month =
                    YearMonth.parse(entry.getKey(), keyFormatter);

            displayData.put(
                    month.format(labelFormatter),
                    entry.getValue()
            );
        }

        return displayData;
    }

    // Selected month: Daily order counts

    public Map<String, Integer> getOrdersForMonth(
            int year, int month) {

        Map<String, Integer> result = new LinkedHashMap<>();

        YearMonth selectedMonth = YearMonth.of(year, month);

        for (int day = 1;
             day <= selectedMonth.lengthOfMonth();
             day++) {

            LocalDate date = selectedMonth.atDay(day);

            result.put(date.format(KEY_FORMAT), 0);
        }

        String sql =
                "SELECT DATE(ordered_time) AS order_date, " +
                "COUNT(*) AS total_orders " +
                "FROM orders " +
                "WHERE ordered_time >= ? AND ordered_time < ? " +
                "GROUP BY DATE(ordered_time) " +
                "ORDER BY order_date";

        try (Connection connection = DBConnection.getConnection();

             PreparedStatement statement =
                     connection.prepareStatement(sql)) {

            statement.setDate(
                    1,
                    java.sql.Date.valueOf(selectedMonth.atDay(1))
            );

            statement.setDate(
                    2,
                    java.sql.Date.valueOf(
                            selectedMonth.plusMonths(1).atDay(1)
                    )
            );

            try (ResultSet rs = statement.executeQuery()) {

                while (rs.next()) {

                    LocalDate date =
                            rs.getDate("order_date").toLocalDate();

                    String key = date.format(KEY_FORMAT);

                    if (result.containsKey(key)) {

                        result.put(
                                key,
                                rs.getInt("total_orders")
                        );
                    }
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return formatDailyLabels(result);
    }

    // Date range: Daily order counts, inclusive

    public Map<String, Integer> getOrdersForDateRange(
            LocalDate fromDate, LocalDate toDate) {

        Map<String, Integer> result = new LinkedHashMap<>();

        for (LocalDate date = fromDate;
             !date.isAfter(toDate);
             date = date.plusDays(1)) {

            result.put(date.format(KEY_FORMAT), 0);
        }

        String sql =
                "SELECT DATE(ordered_time) AS order_date, " +
                "COUNT(*) AS total_orders " +
                "FROM orders " +
                "WHERE ordered_time >= ? AND ordered_time < ? " +
                "GROUP BY DATE(ordered_time) " +
                "ORDER BY order_date";

        try (Connection connection = DBConnection.getConnection();

             PreparedStatement statement =
                     connection.prepareStatement(sql)) {

            statement.setDate(
                    1,
                    java.sql.Date.valueOf(fromDate)
            );

            statement.setDate(
                    2,
                    java.sql.Date.valueOf(toDate.plusDays(1))
            );

            try (ResultSet rs = statement.executeQuery()) {

                while (rs.next()) {

                    LocalDate date =
                            rs.getDate("order_date").toLocalDate();

                    String key = date.format(KEY_FORMAT);

                    if (result.containsKey(key)) {

                        result.put(
                                key,
                                rs.getInt("total_orders")
                        );
                    }
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return formatDailyLabels(result);
    }

    // Convert yyyy-MM-dd keys into readable order labels

    private Map<String, Integer> formatDailyLabels(
            Map<String, Integer> dailyOrders) {

        Map<String, Integer> displayData = new LinkedHashMap<>();

        for (Map.Entry<String, Integer> entry : dailyOrders.entrySet()) {

            LocalDate date =
                    LocalDate.parse(entry.getKey(), KEY_FORMAT);

            displayData.put(
                    date.format(LABEL_FORMAT),
                    entry.getValue()
            );
        }

        return displayData;
    }

    // ==========================================
    // REVENUE ANALYTICS
    // ==========================================

    // Total revenue from successful payments

    public BigDecimal getTotalRevenue() {

        String sql =
                "SELECT COALESCE(SUM(p.amount), 0) AS total_revenue " +
                "FROM payments p " +
                "JOIN orders o ON p.order_id = o.order_id " +
                "WHERE p.payment_status = 'SUCCESS' " +
                "AND o.order_status <> 'CANCELLED'";

        try (Connection connection = DBConnection.getConnection();

             PreparedStatement statement =
                     connection.prepareStatement(sql);

             ResultSet rs = statement.executeQuery()) {

            if (rs.next()) {

                BigDecimal revenue =
                        rs.getBigDecimal("total_revenue");

                return revenue != null ? revenue : BigDecimal.ZERO;
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return BigDecimal.ZERO;
    }

    // Default: Last 12 months revenue

    public Map<String, BigDecimal> getMonthlyRevenue() {

        Map<String, BigDecimal> result = new LinkedHashMap<>();

        YearMonth currentMonth = YearMonth.now();

        YearMonth startMonth = currentMonth.minusMonths(11);

        DateTimeFormatter keyFormatter =
                DateTimeFormatter.ofPattern("yyyy-MM");

        DateTimeFormatter labelFormatter =
                DateTimeFormatter.ofPattern("MMM yyyy");

        for (int i = 0; i < 12; i++) {

            YearMonth month = startMonth.plusMonths(i);

            result.put(month.format(keyFormatter), BigDecimal.ZERO);
        }

        LocalDate startDate = startMonth.atDay(1);

        LocalDate endDate = currentMonth.plusMonths(1).atDay(1);

        String sql =
                "SELECT DATE_FORMAT(p.payment_date, '%Y-%m') AS month_key, " +
                "SUM(p.amount) AS revenue " +
                "FROM payments p " +
                "JOIN orders o ON p.order_id = o.order_id " +
                "WHERE p.payment_status = 'SUCCESS' " +
                "AND o.order_status <> 'CANCELLED' " +
                "AND p.payment_date >= ? " +
                "AND p.payment_date < ? " +
                "GROUP BY DATE_FORMAT(p.payment_date, '%Y-%m') " +
                "ORDER BY month_key";

        try (Connection connection = DBConnection.getConnection();

             PreparedStatement statement =
                     connection.prepareStatement(sql)) {

            statement.setTimestamp(
                    1,
                    java.sql.Timestamp.valueOf(
                            startDate.atStartOfDay()
                    )
            );

            statement.setTimestamp(
                    2,
                    java.sql.Timestamp.valueOf(
                            endDate.atStartOfDay()
                    )
            );

            try (ResultSet rs = statement.executeQuery()) {

                while (rs.next()) {

                    String key = rs.getString("month_key");

                    if (result.containsKey(key)) {

                        BigDecimal revenue =
                                rs.getBigDecimal("revenue");

                        result.put(
                                key,
                                revenue != null ? revenue : BigDecimal.ZERO
                        );
                    }
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        Map<String, BigDecimal> displayData = new LinkedHashMap<>();

        for (Map.Entry<String, BigDecimal> entry : result.entrySet()) {

            YearMonth month =
                    YearMonth.parse(entry.getKey(), keyFormatter);

            displayData.put(
                    month.format(labelFormatter),
                    entry.getValue()
            );
        }

        return displayData;
    }

    // Selected month: Daily revenue

    public Map<String, BigDecimal> getRevenueForMonth(
            int year, int month) {

        Map<String, BigDecimal> result = new LinkedHashMap<>();

        YearMonth selectedMonth = YearMonth.of(year, month);

        for (int day = 1;
             day <= selectedMonth.lengthOfMonth();
             day++) {

            LocalDate date = selectedMonth.atDay(day);

            result.put(date.format(KEY_FORMAT), BigDecimal.ZERO);
        }

        LocalDate startDate = selectedMonth.atDay(1);

        LocalDate endDate =
                selectedMonth.plusMonths(1).atDay(1);

        String sql =
                "SELECT DATE(p.payment_date) AS revenue_date, " +
                "SUM(p.amount) AS revenue " +
                "FROM payments p " +
                "JOIN orders o ON p.order_id = o.order_id " +
                "WHERE p.payment_status = 'SUCCESS' " +
                "AND o.order_status <> 'CANCELLED' " +
                "AND p.payment_date >= ? AND p.payment_date < ? " +
                "GROUP BY DATE(p.payment_date) " +
                "ORDER BY revenue_date";

        try (Connection connection = DBConnection.getConnection();

             PreparedStatement statement =
                     connection.prepareStatement(sql)) {

            statement.setTimestamp(
                    1,
                    java.sql.Timestamp.valueOf(
                            startDate.atStartOfDay()
                    )
            );

            statement.setTimestamp(
                    2,
                    java.sql.Timestamp.valueOf(
                            endDate.atStartOfDay()
                    )
            );

            try (ResultSet rs = statement.executeQuery()) {

                while (rs.next()) {

                    LocalDate date =
                            rs.getDate("revenue_date").toLocalDate();

                    String key = date.format(KEY_FORMAT);

                    if (result.containsKey(key)) {

                        BigDecimal revenue =
                                rs.getBigDecimal("revenue");

                        result.put(
                                key,
                                revenue != null ? revenue : BigDecimal.ZERO
                        );
                    }
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return formatRevenueDailyLabels(result);
    }

    // Custom date range: Daily revenue, inclusive

    public Map<String, BigDecimal> getRevenueForDateRange(
            LocalDate fromDate, LocalDate toDate) {

        Map<String, BigDecimal> result = new LinkedHashMap<>();

        for (LocalDate date = fromDate;
             !date.isAfter(toDate);
             date = date.plusDays(1)) {

            result.put(date.format(KEY_FORMAT), BigDecimal.ZERO);
        }

        String sql =
                "SELECT DATE(p.payment_date) AS revenue_date, " +
                "SUM(p.amount) AS revenue " +
                "FROM payments p " +
                "JOIN orders o ON p.order_id = o.order_id " +
                "WHERE p.payment_status = 'SUCCESS' " +
                "AND o.order_status <> 'CANCELLED' " +
                "AND p.payment_date >= ? " +
                "AND p.payment_date < ? " +
                "GROUP BY DATE(p.payment_date) " +
                "ORDER BY revenue_date";

        try (Connection connection = DBConnection.getConnection();

             PreparedStatement statement =
                     connection.prepareStatement(sql)) {

            statement.setTimestamp(
                    1,
                    java.sql.Timestamp.valueOf(
                            fromDate.atStartOfDay()
                    )
            );

            statement.setTimestamp(
                    2,
                    java.sql.Timestamp.valueOf(
                            toDate.plusDays(1).atStartOfDay()
                    )
            );

            try (ResultSet rs = statement.executeQuery()) {

                while (rs.next()) {

                    LocalDate date =
                            rs.getDate("revenue_date").toLocalDate();

                    String key = date.format(KEY_FORMAT);

                    if (result.containsKey(key)) {

                        BigDecimal revenue =
                                rs.getBigDecimal("revenue");

                        result.put(
                                key,
                                revenue != null ? revenue : BigDecimal.ZERO
                        );
                    }
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return formatRevenueDailyLabels(result);
    }

    // Convert yyyy-MM-dd keys into readable revenue labels

    private Map<String, BigDecimal> formatRevenueDailyLabels(
            Map<String, BigDecimal> dailyRevenue) {

        Map<String, BigDecimal> displayData = new LinkedHashMap<>();

        for (Map.Entry<String, BigDecimal> entry : dailyRevenue.entrySet()) {

            LocalDate date =
                    LocalDate.parse(entry.getKey(), KEY_FORMAT);

            displayData.put(
                    date.format(REVENUE_LABEL_FORMAT),
                    entry.getValue()
            );
        }

        return displayData;
    }

}
