
package com.aromatales.model;

public class Restaurant {

    private int restaurantId;
    private String restaurantName;
    private String cuisineType;
    private String deliveryTime;
    private String address;
    private String city;
    private double rating;
    private boolean isActive;
    private String restaurantImage;

    public Restaurant() {

    }

    public Restaurant(int restaurantId, String restaurantName,
            String cuisineType, String deliveryTime,
            String address, String city, double rating,
            boolean isActive, String restaurantImage) {

        this.restaurantId = restaurantId;
        this.restaurantName = restaurantName;
        this.cuisineType = cuisineType;
        this.deliveryTime = deliveryTime;
        this.address = address;
        this.city = city;
        this.rating = rating;
        this.isActive = isActive;
        this.restaurantImage = restaurantImage;
    }
    
    public Restaurant(String restaurantName, String cuisineType, String deliveryTime, String address, String city,
			double rating, boolean isActive, String restaurantImage) {
		super();
		this.restaurantName = restaurantName;
		this.cuisineType = cuisineType;
		this.deliveryTime = deliveryTime;
		this.address = address;
		this.city = city;
		this.rating = rating;
		this.isActive = isActive;
		this.restaurantImage = restaurantImage;
	}

	public int getRestaurantId() {
        return restaurantId;
    }

    public void setRestaurantId(int restaurantId) {
        this.restaurantId = restaurantId;
    }

    public String getRestaurantName() {
        return restaurantName;
    }

    public void setRestaurantName(String restaurantName) {
        this.restaurantName = restaurantName;
    }

    public String getCuisineType() {
        return cuisineType;
    }

    public void setCuisineType(String cuisineType) {
        this.cuisineType = cuisineType;
    }

    public String getDeliveryTime() {
        return deliveryTime;
    }

    public void setDeliveryTime(String deliveryTime) {
        this.deliveryTime = deliveryTime;
    }

    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address;
    }

    public String getCity() {
        return city;
    }

    public void setCity(String city) {
        this.city = city;
    }

    public double getRating() {
        return rating;
    }

    public void setRating(double rating) {
        this.rating = rating;
    }

    public boolean isActive() {
        return isActive;
    }

    public void setActive(boolean active) {
        isActive = active;
    }

    public String getRestaurantImage() {
        return restaurantImage;
    }

    public void setRestaurantImage(String restaurantImage) {
        this.restaurantImage = restaurantImage;
    }

	@Override
	public String toString() {
		return "Restaurant [restaurantId=" + restaurantId + ", restaurantName=" + restaurantName + ", cuisineType="
				+ cuisineType + ", deliveryTime=" + deliveryTime + ", address=" + address + ", city=" + city
				+ ", rating=" + rating + ", isActive=" + isActive + ", restaurantImage=" + restaurantImage + "]";
	}
    
    
}

