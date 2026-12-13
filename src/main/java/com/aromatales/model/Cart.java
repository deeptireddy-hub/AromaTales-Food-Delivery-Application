
package com.aromatales.model;

import java.sql.Timestamp;

public class Cart {

    private int cartId;
    private int userId;
    private Timestamp createdTime;
    private Timestamp updatedTime;

    public Cart() {
    }

	public Cart(int cartId, int userId, Timestamp createdTime, Timestamp updatedTime) {
		super();
		this.cartId = cartId;
		this.userId = userId;
		this.createdTime = createdTime;
		this.updatedTime = updatedTime;
	}

	public int getCartId() {
		return cartId;
	}

	public void setCartId(int cartId) {
		this.cartId = cartId;
	}

	public int getUserId() {
		return userId;
	}

	public void setUserId(int userId) {
		this.userId = userId;
	}

	public Timestamp getCreatedTime() {
		return createdTime;
	}

	public void setCreatedTime(Timestamp createdTime) {
		this.createdTime = createdTime;
	}

	public Timestamp getUpdatedTime() {
		return updatedTime;
	}

	public void setUpdatedTime(Timestamp updatedTime) {
		this.updatedTime = updatedTime;
	}

	@Override
	public String toString() {
		return "Cart [cartId=" + cartId + ", userId=" + userId + ", createdTime=" + createdTime + ", updatedTime="
				+ updatedTime + "]";
	}

    
}
