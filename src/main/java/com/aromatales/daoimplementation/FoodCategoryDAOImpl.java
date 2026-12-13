
package com.aromatales.daoimplementation;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.aromatales.dao.FoodCategoryDAO;
import com.aromatales.model.FoodCategory;
import com.aromatales.utility.DBConnection;

public class FoodCategoryDAOImpl implements FoodCategoryDAO {

    private static final String INSERT =
        "INSERT INTO food_categories (category_name, category_image, description, is_active) VALUES (?, ?, ?, ?)";

    private static final String SELECT_BY_ID =
        "SELECT * FROM food_categories WHERE category_id = ?";

    private static final String SELECT_ALL =
        "SELECT * FROM food_categories";

    private static final String SELECT_ACTIVE =
        "SELECT * FROM food_categories WHERE is_active = TRUE";

    private static final String UPDATE =
        "UPDATE food_categories SET category_name = ?, category_image = ?, description = ?, is_active = ? WHERE category_id = ?";

    private static final String DELETE =
        "DELETE FROM food_categories WHERE category_id = ?";

    @Override
    public int addCategory(FoodCategory category) {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(INSERT)) {

            ps.setString(1, category.getCategoryName());
            ps.setString(2, category.getCategoryImage());
            ps.setString(3, category.getDescription());
            ps.setBoolean(4, category.isActive());

            return ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    @Override
    public FoodCategory getCategoryById(int categoryId) {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(SELECT_BY_ID)) {

            ps.setInt(1, categoryId);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapCategory(rs);
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    @Override
    public List<FoodCategory> getAllCategories() {
        List<FoodCategory> categories = new ArrayList<>();

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(SELECT_ALL);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                categories.add(mapCategory(rs));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return categories;
    }

    @Override
    public List<FoodCategory> getActiveCategories() {
        List<FoodCategory> categories = new ArrayList<>();

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(SELECT_ACTIVE);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                categories.add(mapCategory(rs));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return categories;
    }

    @Override
    public int updateCategory(FoodCategory category) {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(UPDATE)) {

            ps.setString(1, category.getCategoryName());
            ps.setString(2, category.getCategoryImage());
            ps.setString(3, category.getDescription());
            ps.setBoolean(4, category.isActive());
            ps.setInt(5, category.getCategoryId());

            return ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    @Override
    public int deleteCategory(int categoryId) {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(DELETE)) {

            ps.setInt(1, categoryId);
            return ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    private FoodCategory mapCategory(ResultSet rs) throws SQLException {
        return new FoodCategory(
            rs.getInt("category_id"),
            rs.getString("category_name"),
            rs.getString("category_image"),
            rs.getString("description"),
            rs.getBoolean("is_active")
        );
    }
}
