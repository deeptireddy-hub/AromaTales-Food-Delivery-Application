package com.aromatales.model;

import java.sql.Timestamp;

public class Order {

    private int orderId;
    private int userId;
    private int restaurantId;
    private int addressId;
    private String orderStatus;
    private double subtotal;
    private double gstAmount;
    private double deliveryCharge;
    private double discountAmount;
    private double totalAmount;
    private Timestamp orderedTime;
    private int deliveryAgentId;

    public Order() {
    }

	public Order(int orderId, int userId, int restaurantId, int addressId, String orderStatus, double subtotal,
			double gstAmount, double deliveryCharge, double discountAmount, double totalAmount, Timestamp orderedTime) {
		super();
		this.orderId = orderId;
		this.userId = userId;
		this.restaurantId = restaurantId;
		this.addressId = addressId;
		this.orderStatus = orderStatus;
		this.subtotal = subtotal;
		this.gstAmount = gstAmount;
		this.deliveryCharge = deliveryCharge;
		this.discountAmount = discountAmount;
		this.totalAmount = totalAmount;
		this.orderedTime = orderedTime;
	}
	
	public Order(int userId, int restaurantId, int addressId, String orderStatus, double subtotal, double gstAmount,
			double deliveryCharge, double discountAmount, double totalAmount) {
		super();
		this.userId = userId;
		this.restaurantId = restaurantId;
		this.addressId = addressId;
		this.orderStatus = orderStatus;
		this.subtotal = subtotal;
		this.gstAmount = gstAmount;
		this.deliveryCharge = deliveryCharge;
		this.discountAmount = discountAmount;
		this.totalAmount = totalAmount;
	}

	public int getOrderId() {
		return orderId;
	}

	public void setOrderId(int orderId) {
		this.orderId = orderId;
	}

	public int getUserId() {
		return userId;
	}

	public void setUserId(int userId) {
		this.userId = userId;
	}

	public int getRestaurantId() {
		return restaurantId;
	}

	public void setRestaurantId(int restaurantId) {
		this.restaurantId = restaurantId;
	}

	public int getAddressId() {
		return addressId;
	}

	public void setAddressId(int addressId) {
		this.addressId = addressId;
	}

	public String getOrderStatus() {
		return orderStatus;
	}

	public void setOrderStatus(String orderStatus) {
		this.orderStatus = orderStatus;
	}

	public double getSubtotal() {
		return subtotal;
	}

	public void setSubtotal(double subtotal) {
		this.subtotal = subtotal;
	}

	public double getGstAmount() {
		return gstAmount;
	}

	public void setGstAmount(double gstAmount) {
		this.gstAmount = gstAmount;
	}

	public double getDeliveryCharge() {
		return deliveryCharge;
	}

	public void setDeliveryCharge(double deliveryCharge) {
		this.deliveryCharge = deliveryCharge;
	}

	public double getDiscountAmount() {
		return discountAmount;
	}

	public void setDiscountAmount(double discountAmount) {
		this.discountAmount = discountAmount;
	}

	public double getTotalAmount() {
		return totalAmount;
	}

	public void setTotalAmount(double totalAmount) {
		this.totalAmount = totalAmount;
	}

	public Timestamp getOrderedTime() {
		return orderedTime;
	}

	public void setOrderedTime(Timestamp orderedTime) {
		this.orderedTime = orderedTime;
	}
	
	public int getDeliveryAgentId() {
	    return deliveryAgentId;
	}

	public void setDeliveryAgentId(int deliveryAgentId) {
	    this.deliveryAgentId = deliveryAgentId;
	}

	@Override
	public String toString() {
		return "Order [orderId=" + orderId + ", userId=" + userId + ", restaurantId=" + restaurantId + ", addressId="
				+ addressId + ", orderStatus=" + orderStatus + ", subtotal=" + subtotal + ", gstAmount=" + gstAmount
				+ ", deliveryCharge=" + deliveryCharge + ", discountAmount=" + discountAmount + ", totalAmount="
				+ totalAmount + ", orderedTime=" + orderedTime + "]";
	}

    
}
