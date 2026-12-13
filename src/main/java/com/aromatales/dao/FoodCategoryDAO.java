
package com.aromatales.dao;

import java.util.List;
import com.aromatales.model.FoodCategory;

public interface FoodCategoryDAO {

    int addCategory(FoodCategory category);

    FoodCategory getCategoryById(int categoryId);

    List<FoodCategory> getAllCategories();

    List<FoodCategory> getActiveCategories();

    int updateCategory(FoodCategory category);

    int deleteCategory(int categoryId);
}
