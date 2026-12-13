
package com.aromatales.daoimplementation;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.aromatales.dao.CartDAO;
import com.aromatales.model.CartItem;
import com.aromatales.model.MenuItem;
import com.aromatales.model.Restaurant;
import com.aromatales.utility.DBConnection;

public class CartDAOImpl implements CartDAO {

    // 1. Get cart ID using user ID
    @Override
    public int getCartIdByUserId(int userId) {

        String query = "SELECT cart_id FROM carts WHERE user_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setInt(1, userId);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    return rs.getInt("cart_id");
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return 0;
    }


    // 2. Add item to cart
    @Override
    public int addToCart(int userId, int menuItemId, int quantity) {

        if (userId <= 0 || menuItemId <= 0 || quantity <= 0) {
            return 0;
        }

        Connection con = null;

        try {

            con = DBConnection.getConnection();
            con.setAutoCommit(false);

            int cartId = 0;
            int restaurantId = 0;

            // Get selected menu item's restaurant and availability
            String menuQuery =
                "SELECT restaurant_id, is_available " +
                "FROM menu_items WHERE menu_item_id = ?";

            try (PreparedStatement ps = con.prepareStatement(menuQuery)) {

                ps.setInt(1, menuItemId);

                try (ResultSet rs = ps.executeQuery()) {

                    if (!rs.next() || !rs.getBoolean("is_available")) {
                        con.rollback();
                        return 0;
                    }

                    restaurantId = rs.getInt("restaurant_id");
                }
            }

            // Find existing cart
            String cartQuery =
                "SELECT cart_id FROM carts WHERE user_id = ? FOR UPDATE";

            try (PreparedStatement ps = con.prepareStatement(cartQuery)) {

                ps.setInt(1, userId);

                try (ResultSet rs = ps.executeQuery()) {

                    if (rs.next()) {
                        cartId = rs.getInt("cart_id");
                    }
                }
            }

            // Create cart if it does not exist
            if (cartId == 0) {

                String insertCart =
                    "INSERT INTO carts (user_id) VALUES (?)";

                try (PreparedStatement ps = con.prepareStatement(
                        insertCart, PreparedStatement.RETURN_GENERATED_KEYS)) {

                    ps.setInt(1, userId);
                    ps.executeUpdate();

                    try (ResultSet rs = ps.getGeneratedKeys()) {

                        if (rs.next()) {
                            cartId = rs.getInt(1);
                        }
                    }
                }
            }

            if (cartId == 0) {
                con.rollback();
                return 0;
            }

            // Check existing cart restaurant
            String restaurantQuery =
                "SELECT DISTINCT mi.restaurant_id " +
                "FROM cart_items ci " +
                "JOIN menu_items mi " +
                "ON ci.menu_item_id = mi.menu_item_id " +
                "WHERE ci.cart_id = ?";

            boolean differentRestaurant = false;

            try (PreparedStatement ps = con.prepareStatement(restaurantQuery)) {

                ps.setInt(1, cartId);

                try (ResultSet rs = ps.executeQuery()) {

                    while (rs.next()) {

                        int existingRestaurantId =
                            rs.getInt("restaurant_id");

                        if (existingRestaurantId != restaurantId) {
                            differentRestaurant = true;
                            break;
                        }
                    }
                }
            }

            // Automatically clear old restaurant items
            if (differentRestaurant) {

                String deleteQuery =
                    "DELETE FROM cart_items WHERE cart_id = ?";

                try (PreparedStatement ps = con.prepareStatement(deleteQuery)) {

                    ps.setInt(1, cartId);
                    ps.executeUpdate();
                }
            }

            // Check whether selected item already exists
            String checkItem =
                "SELECT cart_item_id FROM cart_items " +
                "WHERE cart_id = ? AND menu_item_id = ?";

            int cartItemId = 0;

            try (PreparedStatement ps = con.prepareStatement(checkItem)) {

                ps.setInt(1, cartId);
                ps.setInt(2, menuItemId);

                try (ResultSet rs = ps.executeQuery()) {

                    if (rs.next()) {
                        cartItemId = rs.getInt("cart_item_id");
                    }
                }
            }

            int result;

            // Increase quantity if item already exists
            if (cartItemId > 0) {

                String updateQuery =
                    "UPDATE cart_items " +
                    "SET quantity = quantity + ? " +
                    "WHERE cart_item_id = ?";

                try (PreparedStatement ps = con.prepareStatement(updateQuery)) {

                    ps.setInt(1, quantity);
                    ps.setInt(2, cartItemId);

                    result = ps.executeUpdate();
                }

            } else {

                // Insert new cart item
                String insertItem =
                    "INSERT INTO cart_items " +
                    "(cart_id, menu_item_id, quantity) " +
                    "VALUES (?, ?, ?)";

                try (PreparedStatement ps = con.prepareStatement(insertItem)) {

                    ps.setInt(1, cartId);
                    ps.setInt(2, menuItemId);
                    ps.setInt(3, quantity);

                    result = ps.executeUpdate();
                }
            }

            // Update cart timestamp
            if (result > 0) {

                String updateCart =
                    "UPDATE carts SET updated_time = CURRENT_TIMESTAMP " +
                    "WHERE cart_id = ?";

                try (PreparedStatement ps = con.prepareStatement(updateCart)) {

                    ps.setInt(1, cartId);
                    ps.executeUpdate();
                }
            }

            con.commit();
            return result;

        } catch (SQLException e) {

            if (con != null) {

                try {
                    con.rollback();
                } catch (SQLException ex) {
                    ex.printStackTrace();
                }
            }

            e.printStackTrace();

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

        return 0;
    }


    // 3. Get cart items
    @Override
    public List<CartItem> getCartItems(int userId) {

        List<CartItem> items = new ArrayList<>();

        String query =
            "SELECT ci.* FROM cart_items ci " +
            "JOIN carts c ON ci.cart_id = c.cart_id " +
            "WHERE c.user_id = ? " +
            "ORDER BY ci.added_time ASC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setInt(1, userId);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    CartItem item = new CartItem(
                        rs.getInt("cart_item_id"),
                        rs.getInt("cart_id"),
                        rs.getInt("menu_item_id"),
                        rs.getInt("quantity"),
                        rs.getTimestamp("added_time")
                    );

                    items.add(item);
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return items;
    }


    // 4. Get menu item details from cart
    @Override
    public List<MenuItem> getMenuItemsInCart(int userId) {

        List<MenuItem> menuItems = new ArrayList<>();

        String query =
            "SELECT mi.* FROM menu_items mi " +
            "JOIN cart_items ci ON mi.menu_item_id = ci.menu_item_id " +
            "JOIN carts c ON ci.cart_id = c.cart_id " +
            "WHERE c.user_id = ? " +
            "ORDER BY ci.added_time ASC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setInt(1, userId);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    MenuItem item = new MenuItem(
                        rs.getInt("menu_item_id"),
                        rs.getInt("restaurant_id"),
                        rs.getInt("category_id"),
                        rs.getString("item_name"),
                        rs.getString("description"),
                        rs.getDouble("price"),
                        rs.getBoolean("is_available"),
                        rs.getString("item_image"),
                        rs.getTimestamp("created_time")
                    );

                    menuItems.add(item);
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return menuItems;
    }


    // 5. Get restaurant details from cart
    @Override
    public Restaurant getRestaurantInCart(int userId) {

        String query =
            "SELECT DISTINCT r.* FROM restaurants r " +
            "JOIN menu_items mi ON r.restaurant_id = mi.restaurant_id " +
            "JOIN cart_items ci ON mi.menu_item_id = ci.menu_item_id " +
            "JOIN carts c ON ci.cart_id = c.cart_id " +
            "WHERE c.user_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setInt(1, userId);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    Restaurant restaurant = new Restaurant(
                        rs.getInt("restaurant_id"),
                        rs.getString("restaurant_name"),
                        rs.getString("cuisine_type"),
                        rs.getString("delivery_time"),
                        rs.getString("address"),
                        rs.getString("city"),
                        rs.getDouble("rating"),
                        rs.getBoolean("is_active"),
                        rs.getString("restaurant_image")
                    );

                    return restaurant;
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return null;
    }


    // 6. Update cart item quantity
    @Override
    public int updateCartItem(int cartItemId, int userId, int quantity) {

        if (cartItemId <= 0 || userId <= 0 || quantity <= 0) {
            return 0;
        }

        String query =
            "UPDATE cart_items SET quantity = ? " +
            "WHERE cart_item_id = ? " +
            "AND cart_id IN " +
            "(SELECT cart_id FROM carts WHERE user_id = ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setInt(1, quantity);
            ps.setInt(2, cartItemId);
            ps.setInt(3, userId);

            return ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return 0;
    }


    // 7. Remove one cart item
    @Override
    public int removeCartItem(int cartItemId, int userId) {

        if (cartItemId <= 0 || userId <= 0) {
            return 0;
        }

        String query =
            "DELETE FROM cart_items " +
            "WHERE cart_item_id = ? " +
            "AND cart_id IN " +
            "(SELECT cart_id FROM carts WHERE user_id = ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setInt(1, cartItemId);
            ps.setInt(2, userId);

            return ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return 0;
    }


    // 8. Clear entire cart
    @Override
    public int clearCart(int userId) {

        if (userId <= 0) {
            return 0;
        }

        String query =
            "DELETE ci FROM cart_items ci " +
            "JOIN carts c ON ci.cart_id = c.cart_id " +
            "WHERE c.user_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setInt(1, userId);

            return ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return 0;
    }
}
