
package com.aromatales.daoimplementation;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.aromatales.dao.MenuItemDAO;
import com.aromatales.model.MenuItem;
import com.aromatales.utility.DBConnection;

public class MenuItemDAOImpl implements MenuItemDAO {

    private static final String INSERT =
        "INSERT INTO menu_items (restaurant_id, category_id, item_name, description, price, is_available, item_image) VALUES (?, ?, ?, ?, ?, ?, ?)";

    private static final String SELECT_BY_ID =
        "SELECT * FROM menu_items WHERE menu_item_id = ?";

    private static final String SELECT_ALL =
        "SELECT * FROM menu_items";

    private static final String SELECT_BY_RESTAURANT =
        "SELECT * FROM menu_items WHERE restaurant_id = ?";

    private static final String SELECT_BY_CATEGORY =
        "SELECT * FROM menu_items WHERE category_id = ?";

    private static final String SELECT_AVAILABLE =
        "SELECT * FROM menu_items WHERE restaurant_id = ? AND is_available = TRUE";

    private static final String UPDATE =
        "UPDATE menu_items SET restaurant_id = ?, category_id = ?, item_name = ?, description = ?, price = ?, is_available = ?, item_image = ? WHERE menu_item_id = ?";

    private static final String DELETE =
        "DELETE FROM menu_items WHERE menu_item_id = ?";
    
    private static final String SEARCH_AVAILABLE =
    	    "SELECT m.* FROM menu_items m "
    	  + "JOIN restaurants r ON m.restaurant_id = r.restaurant_id "
    	  + "WHERE m.is_available = TRUE "
    	  + "AND r.is_active = TRUE "
    	  + "AND m.item_name LIKE ?";

    @Override
    public int addMenuItem(MenuItem item) {

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(INSERT)) {

            ps.setInt(1, item.getRestaurantId());
            ps.setInt(2, item.getCategoryId());
            ps.setString(3, item.getItemName());
            ps.setString(4, item.getDescription());
            ps.setDouble(5, item.getPrice());
            ps.setBoolean(6, item.isAvailable());
            ps.setString(7, item.getItemImage());

            return ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return 0;
    }

    @Override
    public MenuItem getMenuItemById(int menuItemId) {

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(SELECT_BY_ID)) {

            ps.setInt(1, menuItemId);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapMenuItem(rs);
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return null;
    }

    @Override
    public List<MenuItem> getAllMenuItems() {

        List<MenuItem> items = new ArrayList<>();

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(SELECT_ALL);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                items.add(mapMenuItem(rs));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return items;
    }

    @Override
    public List<MenuItem> getMenuItemsByRestaurant(int restaurantId) {

        List<MenuItem> items = new ArrayList<>();

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(SELECT_BY_RESTAURANT)) {

            ps.setInt(1, restaurantId);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    items.add(mapMenuItem(rs));
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return items;
    }

    @Override
    public List<MenuItem> getMenuItemsByCategory(int categoryId) {

        List<MenuItem> items = new ArrayList<>();

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(SELECT_BY_CATEGORY)) {

            ps.setInt(1, categoryId);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    items.add(mapMenuItem(rs));
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return items;
    }

    @Override
    public List<MenuItem> getAvailableMenuItems(int restaurantId) {

        List<MenuItem> items = new ArrayList<>();

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(SELECT_AVAILABLE)) {

            ps.setInt(1, restaurantId);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    items.add(mapMenuItem(rs));
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return items;
    }

    @Override
    public int updateMenuItem(MenuItem item) {

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(UPDATE)) {

            ps.setInt(1, item.getRestaurantId());
            ps.setInt(2, item.getCategoryId());
            ps.setString(3, item.getItemName());
            ps.setString(4, item.getDescription());
            ps.setDouble(5, item.getPrice());
            ps.setBoolean(6, item.isAvailable());
            ps.setString(7, item.getItemImage());
            ps.setInt(8, item.getMenuItemId());

            return ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return 0;
    }

    @Override
    public int deleteMenuItem(int menuItemId) {

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(DELETE)) {

            ps.setInt(1, menuItemId);

            return ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return 0;
    }
    
    @Override
    public List<MenuItem> searchAvailableMenuItems(String keyword) {

        List<MenuItem> items = new ArrayList<>();

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(SEARCH_AVAILABLE)) {

            ps.setString(1, "%" + keyword + "%");

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {
                    items.add(mapMenuItem(rs));
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return items;
    }

    private MenuItem mapMenuItem(ResultSet rs) throws SQLException {

        return new MenuItem(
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
    }
}
