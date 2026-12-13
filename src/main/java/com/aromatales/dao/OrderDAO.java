package com.aromatales.dao;

import java.util.List;

import com.aromatales.model.Order;
import com.aromatales.model.OrderItem;

public interface OrderDAO {

    int placeOrder(Order order);
    
    int placeOrder(Order order, List<OrderItem> items);

    int addOrderItems(int orderId, List<OrderItem> items);

    Order getOrderById(int orderId);

    List<Order> getOrdersByUserId(int userId);

    List<Order> getAllOrders();

    List<Order> getOrdersByStatus(String orderStatus);

    List<OrderItem> getOrderItemsByOrderId(int orderId);

    int updateOrderStatus(int orderId, String orderStatus);
    
    int getOrderCountByStatus(String orderStatus);

    int cancelOrder(int orderId, int userId);
    
    int assignDeliveryAgent(int orderId, int deliveryAgentId);

    List<Order> getOrdersByDeliveryAgentId(int deliveryAgentId);
}