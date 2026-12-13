
package com.aromatales.dao;

import java.util.List;

import com.aromatales.model.CartItem;
import com.aromatales.model.MenuItem;
import com.aromatales.model.Restaurant;

public interface CartDAO {

    int addToCart(int userId, int menuItemId, int quantity);

    List<CartItem> getCartItems(int userId);

    List<MenuItem> getMenuItemsInCart(int userId);

    Restaurant getRestaurantInCart(int userId);

    int updateCartItem(int cartItemId, int userId, int quantity);

    int removeCartItem(int cartItemId, int userId);

    int clearCart(int userId);

    int getCartIdByUserId(int userId);
}
