
package com.aromatales.dao;

import java.util.List;
import com.aromatales.model.MenuItem;

public interface MenuItemDAO {

    int addMenuItem(MenuItem item);

    MenuItem getMenuItemById(int menuItemId);

    List<MenuItem> getAllMenuItems();

    List<MenuItem> getMenuItemsByRestaurant(int restaurantId);

    List<MenuItem> getMenuItemsByCategory(int categoryId);

    List<MenuItem> getAvailableMenuItems(int restaurantId);

    int updateMenuItem(MenuItem item);

    int deleteMenuItem(int menuItemId);
    
    List<MenuItem> searchAvailableMenuItems(String keyword);
}
