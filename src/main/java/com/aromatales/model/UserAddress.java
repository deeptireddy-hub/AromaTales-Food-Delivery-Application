
package com.aromatales.model;

public class UserAddress {

    private int addressId;
    private int userId;
    private String addressType;
    private String recipientName;
    private String phone;
    private String addressLine;
    private String landmark;
    private String city;
    private String state;
    private String pincode;
    private boolean isDefault;

    public UserAddress() {
    }

    public UserAddress(int addressId, int userId, String addressType,
            String recipientName, String phone, String addressLine,
            String landmark, String city, String state,
            String pincode, boolean isDefault) {

        this.addressId = addressId;
        this.userId = userId;
        this.addressType = addressType;
        this.recipientName = recipientName;
        this.phone = phone;
        this.addressLine = addressLine;
        this.landmark = landmark;
        this.city = city;
        this.state = state;
        this.pincode = pincode;
        this.isDefault = isDefault;
    }
    
    public UserAddress(int userId, String addressType, String recipientName, String phone, String addressLine,
			String landmark, String city, String state, String pincode, boolean isDefault) {
		super();
		this.userId = userId;
		this.addressType = addressType;
		this.recipientName = recipientName;
		this.phone = phone;
		this.addressLine = addressLine;
		this.landmark = landmark;
		this.city = city;
		this.state = state;
		this.pincode = pincode;
		this.isDefault = isDefault;
	}

	public int getAddressId() {
        return addressId;
    }

    public void setAddressId(int addressId) {
        this.addressId = addressId;
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public String getAddressType() {
        return addressType;
    }

    public void setAddressType(String addressType) {
        this.addressType = addressType;
    }

    public String getRecipientName() {
        return recipientName;
    }

    public void setRecipientName(String recipientName) {
        this.recipientName = recipientName;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getAddressLine() {
        return addressLine;
    }

    public void setAddressLine(String addressLine) {
        this.addressLine = addressLine;
    }

    public String getLandmark() {
        return landmark;
    }

    public void setLandmark(String landmark) {
        this.landmark = landmark;
    }

    public String getCity() {
        return city;
    }

    public void setCity(String city) {
        this.city = city;
    }

    public String getState() {
        return state;
    }

    public void setState(String state) {
        this.state = state;
    }

    public String getPincode() {
        return pincode;
    }

    public void setPincode(String pincode) {
        this.pincode = pincode;
    }

    public boolean isDefault() {
        return isDefault;
    }

    public void setDefault(boolean isDefault) {
        this.isDefault = isDefault;
    }

	@Override
	public String toString() {
		return "UserAddress [addressId=" + addressId + ", userId=" + userId + ", addressType=" + addressType
				+ ", recipientName=" + recipientName + ", phone=" + phone + ", addressLine=" + addressLine
				+ ", landmark=" + landmark + ", city=" + city + ", state=" + state + ", pincode=" + pincode
				+ ", isDefault=" + isDefault + "]";
	}
    
    
}
