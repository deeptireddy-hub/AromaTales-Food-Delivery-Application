
package com.aromatales.model;

import java.sql.Timestamp;

public class CartItem {

    private int cartItemId;
    private int cartId;
    private int menuItemId;
    private int quantity;
    private Timestamp addedTime;

    public CartItem() {
    }

    public CartItem(int cartItemId, int cartId,
            int menuItemId, int quantity, Timestamp addedTime) {

        this.cartItemId = cartItemId;
        this.cartId = cartId;
        this.menuItemId = menuItemId;
        this.quantity = quantity;
        this.addedTime = addedTime;
    }

    public int getCartItemId() {
        return cartItemId;
    }

    public void setCartItemId(int cartItemId) {
        this.cartItemId = cartItemId;
    }

    public int getCartId() {
        return cartId;
    }

    public void setCartId(int cartId) {
        this.cartId = cartId;
    }

    public int getMenuItemId() {
        return menuItemId;
    }

    public void setMenuItemId(int menuItemId) {
        this.menuItemId = menuItemId;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    public Timestamp getAddedTime() {
        return addedTime;
    }

    public void setAddedAt(Timestamp addedTime) {
        this.addedTime = addedTime;
    }
    public void setAddedTime(Timestamp addedTime) {
    	this.addedTime = addedTime;
    }

	@Override
	public String toString() {
		return "CartItem [cartItemId=" + cartItemId + ", cartId=" + cartId + ", menuItemId=" + menuItemId
				+ ", quantity=" + quantity + ", addedTime=" + addedTime + "]";
	}
    
    
}
