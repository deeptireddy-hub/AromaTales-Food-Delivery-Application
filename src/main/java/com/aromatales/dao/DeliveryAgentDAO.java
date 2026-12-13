
package com.aromatales.dao;

import java.util.List;
import java.util.Map;

import com.aromatales.model.DeliveryAgent;

public interface DeliveryAgentDAO {

    int addDeliveryAgent(DeliveryAgent agent);

    DeliveryAgent getDeliveryAgentById(int deliveryAgentId);

    DeliveryAgent getDeliveryAgentByUserId(int userId);

    List<DeliveryAgent> getAllDeliveryAgents();

    List<DeliveryAgent> getAvailableDeliveryAgents();

    int updateDeliveryAgent(DeliveryAgent agent);

    int updateAvailability(int deliveryAgentId, boolean isAvailable);

    int getDeliveryAgentCountByAvailability(boolean isAvailable);
    
    List<Map<String, Object>> getAllDeliveryAgentsWithUserDetails();
    
    int deleteDeliveryAgent(int deliveryAgentId);
}
