
package com.aromatales.dao;

import java.util.List;
import com.aromatales.model.Restaurant;

public interface RestaurantDAO {

    int addRestaurant(Restaurant restaurant);

    Restaurant getRestaurantById(int restaurantId);

    List<Restaurant> getAllRestaurants();
    
    List<Restaurant> getActiveRestaurants();

    int updateRestaurant(Restaurant restaurant);

    int deleteRestaurant(int restaurantId);
    
    List<Restaurant> searchActiveRestaurants(String keyword);
    
    int updateRestaurantStatus(int restaurantId, boolean active);
}
