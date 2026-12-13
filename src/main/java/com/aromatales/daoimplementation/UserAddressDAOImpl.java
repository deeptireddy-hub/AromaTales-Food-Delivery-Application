
package com.aromatales.daoimplementation;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.aromatales.dao.UserAddressDAO;
import com.aromatales.model.UserAddress;
import com.aromatales.utility.DBConnection;

public class UserAddressDAOImpl implements UserAddressDAO {

    private static final String INSERT =
        "INSERT INTO user_addresses (user_id, address_type, recipient_name, phone, address_line, landmark, city, state, pincode, is_default) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

    private static final String SELECT_BY_ID =
        "SELECT * FROM user_addresses WHERE address_id = ?";

    private static final String SELECT_BY_USER =
        "SELECT * FROM user_addresses WHERE user_id = ?";

    private static final String SELECT_DEFAULT =
        "SELECT * FROM user_addresses WHERE user_id = ? AND is_default = TRUE";

    private static final String UPDATE =
        "UPDATE user_addresses SET address_type = ?, recipient_name = ?, phone = ?, address_line = ?, landmark = ?, city = ?, state = ?, pincode = ? WHERE address_id = ? AND user_id = ?";

    private static final String DELETE =
        "DELETE FROM user_addresses WHERE address_id = ? AND user_id = ?";

    private static final String RESET_DEFAULT =
        "UPDATE user_addresses SET is_default = FALSE WHERE user_id = ?";

    private static final String SET_DEFAULT =
        "UPDATE user_addresses SET is_default = TRUE WHERE address_id = ? AND user_id = ?";

    @Override
    public int addAddress(UserAddress address) {

        Connection con = null;

        try {
            con = DBConnection.getConnection();
            con.setAutoCommit(false);

            if (address.isDefault()) {
                try (PreparedStatement reset = con.prepareStatement(RESET_DEFAULT)) {
                    reset.setInt(1, address.getUserId());
                    reset.executeUpdate();
                }
            }

            try (PreparedStatement ps = con.prepareStatement(INSERT)) {

                ps.setInt(1, address.getUserId());
                ps.setString(2, address.getAddressType());
                ps.setString(3, address.getRecipientName());
                ps.setString(4, address.getPhone());
                ps.setString(5, address.getAddressLine());
                ps.setString(6, address.getLandmark());
                ps.setString(7, address.getCity());
                ps.setString(8, address.getState());
                ps.setString(9, address.getPincode());
                ps.setBoolean(10, address.isDefault());

                int result = ps.executeUpdate();
                con.commit();
                return result;
            }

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

    @Override
    public UserAddress getAddressById(int addressId) {

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(SELECT_BY_ID)) {

            ps.setInt(1, addressId);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapAddress(rs);
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return null;
    }

    @Override
    public List<UserAddress> getAddressesByUserId(int userId) {

        List<UserAddress> addresses = new ArrayList<>();

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(SELECT_BY_USER)) {

            ps.setInt(1, userId);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    addresses.add(mapAddress(rs));
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return addresses;
    }

    @Override
    public UserAddress getDefaultAddress(int userId) {

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(SELECT_DEFAULT)) {

            ps.setInt(1, userId);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapAddress(rs);
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return null;
    }

    @Override
    public int updateAddress(UserAddress address) {

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(UPDATE)) {

            ps.setString(1, address.getAddressType());
            ps.setString(2, address.getRecipientName());
            ps.setString(3, address.getPhone());
            ps.setString(4, address.getAddressLine());
            ps.setString(5, address.getLandmark());
            ps.setString(6, address.getCity());
            ps.setString(7, address.getState());
            ps.setString(8, address.getPincode());
            ps.setInt(9, address.getAddressId());
            ps.setInt(10, address.getUserId());

            return ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return 0;
    }

    @Override
    public int deleteAddress(int addressId, int userId) {

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(DELETE)) {

            ps.setInt(1, addressId);
            ps.setInt(2, userId);

            return ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return 0;
    }

    @Override
    public int setDefaultAddress(int addressId, int userId) {

        Connection con = null;

        try {
            con = DBConnection.getConnection();
            con.setAutoCommit(false);

            try (PreparedStatement reset = con.prepareStatement(RESET_DEFAULT)) {
                reset.setInt(1, userId);
                reset.executeUpdate();
            }

            try (PreparedStatement ps = con.prepareStatement(SET_DEFAULT)) {
                ps.setInt(1, addressId);
                ps.setInt(2, userId);

                int result = ps.executeUpdate();

                if (result == 0) {
                    con.rollback();
                    return 0;
                }

                con.commit();
                return result;
            }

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

    private UserAddress mapAddress(ResultSet rs) throws SQLException {

        return new UserAddress(
            rs.getInt("address_id"),
            rs.getInt("user_id"),
            rs.getString("address_type"),
            rs.getString("recipient_name"),
            rs.getString("phone"),
            rs.getString("address_line"),
            rs.getString("landmark"),
            rs.getString("city"),
            rs.getString("state"),
            rs.getString("pincode"),
            rs.getBoolean("is_default")
        );
    }
}
