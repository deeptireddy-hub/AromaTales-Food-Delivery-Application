
package com.aromatales.daoimplementation;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.aromatales.dao.RestaurantDAO;
import com.aromatales.model.Restaurant;
import com.aromatales.utility.DBConnection;

public class RestaurantDAOImpl implements RestaurantDAO {

    // 1. Add Restaurant
    @Override
    public int addRestaurant(Restaurant restaurant) {

        String query = "INSERT INTO restaurants "
                + "(restaurant_name, cuisine_type, delivery_time, "
                + "address, city, rating, is_active, restaurant_image) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setString(1, restaurant.getRestaurantName());
            ps.setString(2, restaurant.getCuisineType());
            ps.setString(3, restaurant.getDeliveryTime());
            ps.setString(4, restaurant.getAddress());
            ps.setString(5, restaurant.getCity());
            ps.setDouble(6, restaurant.getRating());
            ps.setBoolean(7, restaurant.isActive());
            ps.setString(8, restaurant.getRestaurantImage());

            return ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return 0;
    }

    // 2. Get Restaurant By ID
    @Override
    public Restaurant getRestaurantById(int restaurantId) {

        String query = "SELECT * FROM restaurants "
                + "WHERE restaurant_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setInt(1, restaurantId);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    return mapRestaurant(rs);
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return null;
    }

    // 3. Get All Restaurants
    @Override
    public List<Restaurant> getAllRestaurants() {

        List<Restaurant> restaurants = new ArrayList<>();

        String query = "SELECT * FROM restaurants";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                restaurants.add(mapRestaurant(rs));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return restaurants;
    }

    // 4. Get Active Restaurants
    @Override
    public List<Restaurant> getActiveRestaurants() {

        List<Restaurant> restaurants = new ArrayList<>();

        String query = "SELECT * FROM restaurants "
                + "WHERE is_active = TRUE";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                restaurants.add(mapRestaurant(rs));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return restaurants;
    }

    // 5. Update Restaurant
    @Override
    public int updateRestaurant(Restaurant restaurant) {

        String query = "UPDATE restaurants SET "
                + "restaurant_name = ?, cuisine_type = ?, "
                + "delivery_time = ?, address = ?, city = ?, "
                + "rating = ?, is_active = ?, restaurant_image = ? "
                + "WHERE restaurant_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setString(1, restaurant.getRestaurantName());
            ps.setString(2, restaurant.getCuisineType());
            ps.setString(3, restaurant.getDeliveryTime());
            ps.setString(4, restaurant.getAddress());
            ps.setString(5, restaurant.getCity());
            ps.setDouble(6, restaurant.getRating());
            ps.setBoolean(7, restaurant.isActive());
            ps.setString(8, restaurant.getRestaurantImage());
            ps.setInt(9, restaurant.getRestaurantId());

            return ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return 0;
    }

    // 6. Delete Restaurant
    @Override
    public int deleteRestaurant(int restaurantId) {

        String query = "DELETE FROM restaurants "
                + "WHERE restaurant_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setInt(1, restaurantId);

            return ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return 0;
    }
    
    //7.Search Restaurants
    
    @Override
    public List<Restaurant> searchActiveRestaurants(String keyword) {

        List<Restaurant> restaurants = new ArrayList<>();

        String sql = "SELECT * FROM restaurants "
                   + "WHERE is_active = TRUE "
                   + "AND restaurant_name LIKE ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, "%" + keyword + "%");

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {
                    restaurants.add(mapRestaurant(rs));
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return restaurants;
    }
    
 // 8. Activate / Deactivate Restaurant
    @Override
    public int updateRestaurantStatus(int restaurantId, boolean active) {

        String query = "UPDATE restaurants SET is_active = ? "
                     + "WHERE restaurant_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setBoolean(1, active);
            ps.setInt(2, restaurantId);

            return ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return 0;
    }
    // Common method to convert ResultSet into Restaurant object
    private Restaurant mapRestaurant(ResultSet rs)
            throws SQLException {

        Restaurant restaurant = new Restaurant();

        restaurant.setRestaurantId(
                rs.getInt("restaurant_id"));

        restaurant.setRestaurantName(
                rs.getString("restaurant_name"));

        restaurant.setCuisineType(
                rs.getString("cuisine_type"));

        restaurant.setDeliveryTime(
                rs.getString("delivery_time"));

        restaurant.setAddress(
                rs.getString("address"));

        restaurant.setCity(
                rs.getString("city"));

        restaurant.setRating(
                rs.getDouble("rating"));

        restaurant.setActive(
                rs.getBoolean("is_active"));

        restaurant.setRestaurantImage(
                rs.getString("restaurant_image"));

        return restaurant;
    }
}

