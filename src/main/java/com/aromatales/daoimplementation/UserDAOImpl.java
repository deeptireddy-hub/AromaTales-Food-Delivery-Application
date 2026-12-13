
package com.aromatales.daoimplementation;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.aromatales.dao.UserDAO;
import com.aromatales.model.User;
import com.aromatales.utility.DBConnection;

public class UserDAOImpl implements UserDAO {

    // 1. Add User and return generated User ID
    @Override
    public int addUser(User user) {

        String query = "INSERT INTO users "
                + "(user_name, email, phone, password, role) "
                + "VALUES (?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(
                     query, PreparedStatement.RETURN_GENERATED_KEYS)) {

            ps.setString(1, user.getUserName());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getPhone());
            ps.setString(4, user.getPassword());
            ps.setString(5, user.getRole());

            int rows = ps.executeUpdate();

            if (rows > 0) {
                try (ResultSet rs = ps.getGeneratedKeys()) {
                    if (rs.next()) {
                        int userId = rs.getInt(1);
                        user.setUserId(userId);
                        return userId;
                    }
                }
            }

        } catch (SQLException e) {
            throw new RuntimeException("Unable to register user", e);
        }

        return 0;
    }

    // 2. Get User By ID
    @Override
    public User getUserById(int userId) {

        String query = "SELECT user_id, user_name, email, "
                + "phone, role, created_time, is_active "
                + "FROM users WHERE user_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setInt(1, userId);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapUser(rs, false);
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return null;
    }

    // 3. Get User By Email
    @Override
    public User getUserByEmail(String email) {

        String query = "SELECT * FROM users WHERE email = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setString(1, email);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapUser(rs, true);
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return null;
    }

    // 4. Get All Users
    @Override
    public List<User> getAllUsers() {

        List<User> users = new ArrayList<>();

        String query = "SELECT user_id, user_name, email, "
                + "phone, role, created_time, is_active FROM users";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                users.add(mapUser(rs, false));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return users;
    }

    // 5. Update User
    @Override
    public int updateUser(User user) {

        String query = "UPDATE users SET user_name = ?, "
                + "email = ?, phone = ? WHERE user_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setString(1, user.getUserName());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getPhone());
            ps.setInt(4, user.getUserId());

            return ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return 0;
    }

    // 6. Delete User
    @Override
    public int deleteUser(int userId) {

        String query = "DELETE FROM users WHERE user_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setInt(1, userId);

            return ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return 0;
    }

    // 7. Get Password By User ID
    @Override
    public String getPasswordByUserId(int userId) {

        String query = "SELECT password FROM users WHERE user_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setInt(1, userId);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getString("password");
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return null;
    }

    // 8. Update Password
    @Override
    public boolean updatePassword(int userId, String hashedPassword) {

        String query = "UPDATE users SET password = ? WHERE user_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setString(1, hashedPassword);
            ps.setInt(2, userId);

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }

    // 9. Activate / Deactivate User
    @Override
    public int updateUserStatus(int userId, boolean active) {

        String query = "UPDATE users SET is_active = ? WHERE user_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setBoolean(1, active);
            ps.setInt(2, userId);

            return ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return 0;
    }
    
    @Override
    public List<User> getUsers() {

        List<User> customers = new ArrayList<>();

        String query = "SELECT user_id, user_name, email, phone, "
                + "role, created_time, is_active "
                + "FROM users WHERE role = 'CUSTOMER'";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                customers.add(mapUser(rs, false));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return customers;
    }

    // 10. Common method to convert ResultSet into User object
    private User mapUser(ResultSet rs, boolean includePassword)
            throws SQLException {

        User user = new User();

        user.setUserId(rs.getInt("user_id"));
        user.setUserName(rs.getString("user_name"));
        user.setEmail(rs.getString("email"));
        user.setPhone(rs.getString("phone"));
        user.setRole(rs.getString("role"));
        user.setCreatedTime(rs.getTimestamp("created_time"));
        user.setActive(rs.getBoolean("is_active"));

        if (includePassword) {
            user.setPassword(rs.getString("password"));
        }

        return user;
    }
}
