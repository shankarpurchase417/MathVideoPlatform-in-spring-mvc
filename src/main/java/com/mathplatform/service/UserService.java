package com.mathplatform.service;

import java.util.List;

import com.mathplatform.model.User;

public interface UserService {
    boolean registerUser(User user);
    User loginUser(String email, String password);
    boolean checkEmailExists(String email);
    boolean updatePassword(String email, String newPassword);
    
    List<User> getAllUsers();
    User getUserById(int id);
    void updateUser(User user);
    void deleteUser(int id);

}

