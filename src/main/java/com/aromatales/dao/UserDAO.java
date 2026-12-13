
package com.aromatales.dao;

import java.util.List;

import com.aromatales.model.User;

public interface UserDAO {

    int addUser(User user);

    User getUserById(int userId);

    User getUserByEmail(String email);

    List<User> getAllUsers();

    int updateUser(User user);

    int deleteUser(int userId);

    int updateUserStatus(int userId, boolean active);
    
    List<User> getUsers();
    // Change Password
    String getPasswordByUserId(int userId);

    boolean updatePassword(int userId, String hashedPassword);
}
