package com.mathplatform.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.mathplatform.dao.UserDAO;
import com.mathplatform.model.User;

@Service
public class UserServiceImpl implements UserService {

    @Autowired
    private UserDAO userDAO;

    @Override
    public boolean registerUser(User user) {
        return userDAO.saveUser(user);
    }

    @Override
    public User loginUser(String email, String password) {
        return userDAO.getUserByEmailAndPassword(email, password);
    }

    @Override
    public boolean checkEmailExists(String email) {
        return userDAO.isEmailExists(email);
    }
    @Override
    public boolean updatePassword(String email, String newPassword) {
        return userDAO.updatePassword(email, newPassword);
    }
    @Override
    public List<User> getAllUsers() {
        return userDAO.getAllUsers();
    }

    @Override
    public User getUserById(int id) {
        return userDAO.getUserById(id);
    }

    @Override
    public void updateUser(User user) {
        userDAO.updateUser(user);
    }

    @Override
    public void deleteUser(int id) {
        userDAO.deleteUser(id);
    }


}


