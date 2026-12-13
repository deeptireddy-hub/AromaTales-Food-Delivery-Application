
package com.aromatales.daoimplementation;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.aromatales.dao.DeliveryAgentDAO;
import com.aromatales.model.DeliveryAgent;
import com.aromatales.utility.DBConnection;

public class DeliveryAgentDAOImpl implements DeliveryAgentDAO {

    @Override
    public int addDeliveryAgent(DeliveryAgent agent) {

        String query = "INSERT INTO delivery_agents "
                + "(user_id, vehicle_type, vehicle_number, is_available) "
                + "VALUES (?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setInt(1, agent.getUserId());
            ps.setString(2, agent.getVehicleType());
            ps.setString(3, agent.getVehicleNumber());
            ps.setBoolean(4, agent.isAvailable());

            return ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return 0;
    }

    @Override
    public DeliveryAgent getDeliveryAgentById(int deliveryAgentId) {

        String query = "SELECT * FROM delivery_agents "
                + "WHERE delivery_agent_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setInt(1, deliveryAgentId);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapDeliveryAgent(rs);
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return null;
    }

    @Override
    public DeliveryAgent getDeliveryAgentByUserId(int userId) {

        String query = "SELECT * FROM delivery_agents WHERE user_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setInt(1, userId);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapDeliveryAgent(rs);
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return null;
    }

    @Override
    public List<DeliveryAgent> getAllDeliveryAgents() {

        List<DeliveryAgent> agents = new ArrayList<>();

        String query = "SELECT * FROM delivery_agents "
                + "ORDER BY created_time DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                agents.add(mapDeliveryAgent(rs));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return agents;
    }

    @Override
    public List<DeliveryAgent> getAvailableDeliveryAgents() {

        List<DeliveryAgent> agents = new ArrayList<>();

        String query = "SELECT * FROM delivery_agents "
                + "WHERE is_available = TRUE "
                + "ORDER BY created_time DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                agents.add(mapDeliveryAgent(rs));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return agents;
    }

    @Override
    public int updateDeliveryAgent(DeliveryAgent agent) {

        String query = "UPDATE delivery_agents SET "
                + "user_id = ?, vehicle_type = ?, vehicle_number = ?, "
                + "is_available = ? WHERE delivery_agent_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setInt(1, agent.getUserId());
            ps.setString(2, agent.getVehicleType());
            ps.setString(3, agent.getVehicleNumber());
            ps.setBoolean(4, agent.isAvailable());
            ps.setInt(5, agent.getDeliveryAgentId());

            return ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return 0;
    }

    @Override
    public int updateAvailability(int deliveryAgentId, boolean isAvailable) {

        String query = "UPDATE delivery_agents SET is_available = ? "
                + "WHERE delivery_agent_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setBoolean(1, isAvailable);
            ps.setInt(2, deliveryAgentId);

            return ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return 0;
    }
    
    @Override
    public int getDeliveryAgentCountByAvailability(boolean isAvailable) {

        String query = "SELECT COUNT(*) FROM delivery_agents WHERE is_available = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setBoolean(1, isAvailable);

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
    public List<Map<String, Object>> getAllDeliveryAgentsWithUserDetails() {

        List<Map<String, Object>> agents = new ArrayList<>();

        String query = "SELECT da.delivery_agent_id, da.user_id, " +
                       "u.user_name, u.email, u.phone, " +
                       "da.vehicle_type, da.vehicle_number, " +
                       "da.is_available, da.created_time " +
                       "FROM delivery_agents da " +
                       "JOIN users u ON da.user_id = u.user_id " +
                       "ORDER BY da.created_time DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                Map<String, Object> agent = new HashMap<>();

                agent.put("deliveryAgentId", rs.getInt("delivery_agent_id"));
                agent.put("userId", rs.getInt("user_id"));
                agent.put("userName", rs.getString("user_name"));
                agent.put("email", rs.getString("email"));
                agent.put("phone", rs.getString("phone"));
                agent.put("vehicleType", rs.getString("vehicle_type"));
                agent.put("vehicleNumber", rs.getString("vehicle_number"));
                agent.put("isAvailable", rs.getBoolean("is_available"));
                agent.put("createdTime", rs.getTimestamp("created_time"));

                agents.add(agent);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return agents;
    }

    @Override
    public int deleteDeliveryAgent(int deliveryAgentId) {

        String query = "DELETE FROM delivery_agents "
                + "WHERE delivery_agent_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setInt(1, deliveryAgentId);

            return ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return 0;
    }

    private DeliveryAgent mapDeliveryAgent(ResultSet rs)
            throws SQLException {

        DeliveryAgent agent = new DeliveryAgent();

        agent.setDeliveryAgentId(
                rs.getInt("delivery_agent_id"));

        agent.setUserId(
                rs.getInt("user_id"));

        agent.setVehicleType(
                rs.getString("vehicle_type"));

        agent.setVehicleNumber(
                rs.getString("vehicle_number"));

        agent.setAvailable(
                rs.getBoolean("is_available"));

        agent.setCreatedtime(
                rs.getTimestamp("created_time"));

        return agent;
    }
}
