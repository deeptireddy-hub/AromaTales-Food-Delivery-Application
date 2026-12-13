
package com.aromatales.model;

import java.sql.Timestamp;

public class MenuItem {

	private int menuItemId;
	private int restaurantId;
	private int categoryId;
	private String itemName;
	private String description;
	private double price;
	private boolean isAvailable;
	private String itemImage;
	private Timestamp createdTime;

	public MenuItem() {
	}

	public MenuItem(int menuItemId, int restaurantId, int categoryId, String itemName, String description, double price,
			boolean isAvailable, String itemImage, Timestamp createdTime) {
		super();
		this.menuItemId = menuItemId;
		this.restaurantId = restaurantId;
		this.categoryId = categoryId;
		this.itemName = itemName;
		this.description = description;
		this.price = price;
		this.isAvailable = isAvailable;
		this.itemImage = itemImage;
		this.createdTime = createdTime;
	}
	
	public MenuItem(int restaurantId, int categoryId, String itemName, String description, double price,
			boolean isAvailable, String itemImage) {
		super();
		this.restaurantId = restaurantId;
		this.categoryId = categoryId;
		this.itemName = itemName;
		this.description = description;
		this.price = price;
		this.isAvailable = isAvailable;
		this.itemImage = itemImage;
	}

	public int getMenuItemId() {
		return menuItemId;
	}

	public void setMenuItemId(int menuItemId) {
		this.menuItemId = menuItemId;
	}

	public int getRestaurantId() {
		return restaurantId;
	}

	public void setRestaurantId(int restaurantId) {
		this.restaurantId = restaurantId;
	}

	public int getCategoryId() {
		return categoryId;
	}

	public void setCategoryId(int categoryId) {
		this.categoryId = categoryId;
	}

	public String getItemName() {
		return itemName;
	}

	public void setItemName(String itemName) {
		this.itemName = itemName;
	}

	public String getDescription() {
		return description;
	}

	public void setDescription(String description) {
		this.description = description;
	}

	public double getPrice() {
		return price;
	}

	public void setPrice(double price) {
		this.price = price;
	}

	public boolean isAvailable() {
		return isAvailable;
	}

	public void setAvailable(boolean isAvailable) {
		this.isAvailable = isAvailable;
	}

	public String getItemImage() {
		return itemImage;
	}

	public void setItemImage(String itemImage) {
		this.itemImage = itemImage;
	}

	public Timestamp getCreatedTime() {
		return createdTime;
	}

	public void setCreatedTime(Timestamp createdTime) {
		this.createdTime = createdTime;
	}

	@Override
	public String toString() {
		return "MenuItem [menuItemId=" + menuItemId + ", restaurantId=" + restaurantId + ", categoryId=" + categoryId
				+ ", itemName=" + itemName + ", description=" + description + ", price=" + price + ", isAvailable="
				+ isAvailable + ", itemImage=" + itemImage + ", createdTime=" + createdTime + "]";
	}
	
}
