
package com.aromatales.daoimplementation;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.aromatales.dao.OrderDAO;
import com.aromatales.model.Order;
import com.aromatales.model.OrderItem;
import com.aromatales.utility.DBConnection;

public class OrderDAOImpl implements OrderDAO {

    private static final String INSERT =
        "INSERT INTO orders (user_id, restaurant_id, address_id, " +
        "order_status, subtotal, gst_amount, delivery_charge, " +
        "discount_amount, total_amount) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";

    private static final String INSERT_ORDER_ITEM =
        "INSERT INTO order_items (order_id, menu_item_id, item_name, " +
        "quantity, price, item_total) VALUES (?, ?, ?, ?, ?, ?)";

    private static final String SELECT_BY_ID =
        "SELECT * FROM orders WHERE order_id = ?";

    private static final String SELECT_BY_USER =
        "SELECT * FROM orders WHERE user_id = ? ORDER BY ordered_time DESC";

    private static final String SELECT_ALL =
        "SELECT * FROM orders ORDER BY ordered_time DESC";

    private static final String SELECT_BY_STATUS =
        "SELECT * FROM orders WHERE order_status = ? ORDER BY ordered_time DESC";

    // Fetch food image from menu_items using menu_item_id
    private static final String SELECT_ORDER_ITEMS =
        "SELECT oi.*, mi.item_image " +
        "FROM order_items oi " +
        "LEFT JOIN menu_items mi " +
        "ON oi.menu_item_id = mi.menu_item_id " +
        "WHERE oi.order_id = ?";

    private static final String UPDATE_STATUS =
        "UPDATE orders SET order_status = ? WHERE order_id = ?";

    private static final String CANCEL_ORDER =
        "UPDATE orders SET order_status = 'CANCELLED' " +
        "WHERE order_id = ? AND user_id = ? AND order_status = 'PLACED'";


    @Override
    public int placeOrder(Order order) {

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(
                     INSERT, Statement.RETURN_GENERATED_KEYS)) {

            ps.setInt(1, order.getUserId());
            ps.setInt(2, order.getRestaurantId());
            ps.setInt(3, order.getAddressId());
            ps.setString(4, order.getOrderStatus());
            ps.setDouble(5, order.getSubtotal());
            ps.setDouble(6, order.getGstAmount());
            ps.setDouble(7, order.getDeliveryCharge());
            ps.setDouble(8, order.getDiscountAmount());
            ps.setDouble(9, order.getTotalAmount());

            int result = ps.executeUpdate();

            if (result > 0) {
                try (ResultSet rs = ps.getGeneratedKeys()) {
                    if (rs.next()) {
                        return rs.getInt(1);
                    }
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return 0;
    }


    @Override
    public int placeOrder(Order order, List<OrderItem> items) {

        Connection con = null;
        int orderId = 0;

        try {
            con = DBConnection.getConnection();
            con.setAutoCommit(false);

            // Step 1: Insert order
            try (PreparedStatement ps = con.prepareStatement(
                    INSERT, Statement.RETURN_GENERATED_KEYS)) {

                ps.setInt(1, order.getUserId());
                ps.setInt(2, order.getRestaurantId());
                ps.setInt(3, order.getAddressId());
                ps.setString(4, order.getOrderStatus());
                ps.setDouble(5, order.getSubtotal());
                ps.setDouble(6, order.getGstAmount());
                ps.setDouble(7, order.getDeliveryCharge());
                ps.setDouble(8, order.getDiscountAmount());
                ps.setDouble(9, order.getTotalAmount());

                int result = ps.executeUpdate();

                if (result == 0) {
                    throw new SQLException("Order creation failed.");
                }

                try (ResultSet rs = ps.getGeneratedKeys()) {
                    if (rs.next()) {
                        orderId = rs.getInt(1);
                    } else {
                        throw new SQLException("Order ID not generated.");
                    }
                }
            }

            // Step 2: Insert order items
            try (PreparedStatement ps = con.prepareStatement(
                    INSERT_ORDER_ITEM)) {

                for (OrderItem item : items) {

                    ps.setInt(1, orderId);
                    ps.setInt(2, item.getMenuItemId());
                    ps.setString(3, item.getItemName());
                    ps.setInt(4, item.getQuantity());
                    ps.setDouble(5, item.getPrice());
                    ps.setDouble(6, item.getItemTotal());

                    ps.addBatch();
                }

                ps.executeBatch();
            }

            // Step 3: Commit transaction
            con.commit();

            return orderId;

        } catch (SQLException e) {

            if (con != null) {
                try {
                    con.rollback();
                } catch (SQLException rollbackException) {
                    rollbackException.printStackTrace();
                }
            }

            e.printStackTrace();
            return 0;

        } finally {

            if (con != null) {
                try {
                    con.setAutoCommit(true);
                    con.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        }
    }


    @Override
    public int addOrderItems(int orderId, List<OrderItem> items) {

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(INSERT_ORDER_ITEM)) {

            con.setAutoCommit(false);

            for (OrderItem item : items) {

                ps.setInt(1, orderId);
                ps.setInt(2, item.getMenuItemId());
                ps.setString(3, item.getItemName());
                ps.setInt(4, item.getQuantity());
                ps.setDouble(5, item.getPrice());
                ps.setDouble(6, item.getItemTotal());

                ps.addBatch();
            }

            int[] results = ps.executeBatch();
            con.commit();

            return results.length;

        } catch (SQLException e) {
            e.printStackTrace();
            return 0;
        }
    }


    @Override
    public List<OrderItem> getOrderItemsByOrderId(int orderId) {

        List<OrderItem> items = new ArrayList<>();

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(SELECT_ORDER_ITEMS)) {

            ps.setInt(1, orderId);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    OrderItem item = new OrderItem(
                        rs.getInt("order_item_id"),
                        rs.getInt("order_id"),
                        rs.getInt("menu_item_id"),
                        rs.getString("item_name"),
                        rs.getInt("quantity"),
                        rs.getDouble("price"),
                        rs.getDouble("item_total")
                    );

                    // Set image path fetched from menu_items
                    item.setItemImage(rs.getString("item_image"));

                    items.add(item);
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return items;
    }


    @Override
    public Order getOrderById(int orderId) {

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(SELECT_BY_ID)) {

            ps.setInt(1, orderId);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapOrder(rs);
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return null;
    }


    @Override
    public List<Order> getOrdersByUserId(int userId) {

        List<Order> orders = new ArrayList<>();

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(SELECT_BY_USER)) {

            ps.setInt(1, userId);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    orders.add(mapOrder(rs));
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return orders;
    }


    @Override
    public List<Order> getAllOrders() {

        List<Order> orders = new ArrayList<>();

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(SELECT_ALL);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                orders.add(mapOrder(rs));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return orders;
    }


    @Override
    public List<Order> getOrdersByStatus(String orderStatus) {

        List<Order> orders = new ArrayList<>();

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(SELECT_BY_STATUS)) {

            ps.setString(1, orderStatus);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    orders.add(mapOrder(rs));
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return orders;
    }


    @Override
    public int updateOrderStatus(int orderId, String orderStatus) {

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(UPDATE_STATUS)) {

            ps.setString(1, orderStatus);
            ps.setInt(2, orderId);

            return ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return 0;
    }


    @Override
    public int getOrderCountByStatus(String orderStatus) {

        String query = "SELECT COUNT(*) FROM orders WHERE order_status = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setString(1, orderStatus);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return 0;
    }
    
    @Override
    public int cancelOrder(int orderId, int userId) {

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(CANCEL_ORDER)) {

            ps.setInt(1, orderId);
            ps.setInt(2, userId);

            return ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return 0;
    }

    @Override
    public int assignDeliveryAgent(int orderId, int deliveryAgentId) {

        String query = "UPDATE orders SET delivery_agent_id = ? " +
                       "WHERE order_id = ? " +
                       "AND order_status NOT IN ('DELIVERED', 'CANCELLED')";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setInt(1, deliveryAgentId);
            ps.setInt(2, orderId);

            return ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return 0;
    }


    @Override
    public List<Order> getOrdersByDeliveryAgentId(int deliveryAgentId) {

        List<Order> orders = new ArrayList<>();

        String query = "SELECT * FROM orders " +
                       "WHERE delivery_agent_id = ? " +
                       "ORDER BY ordered_time DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setInt(1, deliveryAgentId);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    orders.add(mapOrder(rs));
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return orders;
    }

    private Order mapOrder(ResultSet rs) throws SQLException {

        Order order = new Order(
            rs.getInt("order_id"),
            rs.getInt("user_id"),
            rs.getInt("restaurant_id"),
            rs.getInt("address_id"),
            rs.getString("order_status"),
            rs.getDouble("subtotal"),
            rs.getDouble("gst_amount"),
            rs.getDouble("delivery_charge"),
            rs.getDouble("discount_amount"),
            rs.getDouble("total_amount"),
            rs.getTimestamp("ordered_time")
        );

        int deliveryAgentId = rs.getInt("delivery_agent_id");

        if (rs.wasNull()) {
            deliveryAgentId = 0;
        }

        order.setDeliveryAgentId(deliveryAgentId);

        return order;
    }
}
