package com.mathplatform.dao;


import java.util.List;

import com.mathplatform.model.User;

public interface UserDAO {
    boolean saveUser(User user);
    User getUserByEmailAndPassword(String email, String password);
    boolean isEmailExists(String email);
    boolean updatePassword(String email, String newPassword);
    
    
    List<User> getAllUsers();
    User getUserById(int id);
    void updateUser(User user);
    void deleteUser(int id);

}

