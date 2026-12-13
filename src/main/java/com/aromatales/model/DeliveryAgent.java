
package com.aromatales.model;

import java.sql.Timestamp;

public class DeliveryAgent {

    private int deliveryAgentId;
    private int userId;
    private String vehicleType;
    private String vehicleNumber;
    private boolean isAvailable;
    private Timestamp createdtime;

    public DeliveryAgent() {
    }

	public DeliveryAgent(int deliveryAgentId, int userId, String vehicleType, String vehicleNumber, boolean isAvailable,
			Timestamp createdtime) {
		super();
		this.deliveryAgentId = deliveryAgentId;
		this.userId = userId;
		this.vehicleType = vehicleType;
		this.vehicleNumber = vehicleNumber;
		this.isAvailable = isAvailable;
		this.createdtime = createdtime;
	}
	
	public DeliveryAgent(int userId, String vehicleType, String vehicleNumber, boolean isAvailable) {
		super();
		this.userId = userId;
		this.vehicleType = vehicleType;
		this.vehicleNumber = vehicleNumber;
		this.isAvailable = isAvailable;
	}

	public int getDeliveryAgentId() {
		return deliveryAgentId;
	}

	public void setDeliveryAgentId(int deliveryAgentId) {
		this.deliveryAgentId = deliveryAgentId;
	}

	public int getUserId() {
		return userId;
	}

	public void setUserId(int userId) {
		this.userId = userId;
	}

	public String getVehicleType() {
		return vehicleType;
	}

	public void setVehicleType(String vehicleType) {
		this.vehicleType = vehicleType;
	}

	public String getVehicleNumber() {
		return vehicleNumber;
	}

	public void setVehicleNumber(String vehicleNumber) {
		this.vehicleNumber = vehicleNumber;
	}

	public boolean isAvailable() {
		return isAvailable;
	}

	public void setAvailable(boolean isAvailable) {
		this.isAvailable = isAvailable;
	}

	public Timestamp getCreatedtime() {
		return createdtime;
	}

	public void setCreatedtime(Timestamp createdtime) {
		this.createdtime = createdtime;
	}

	@Override
	public String toString() {
		return "DeliveryAgent [deliveryAgentId=" + deliveryAgentId + ", userId=" + userId + ", vehicleType="
				+ vehicleType + ", vehicleNumber=" + vehicleNumber + ", isAvailable=" + isAvailable + ", createdtime="
				+ createdtime + "]";
	}

   
}
