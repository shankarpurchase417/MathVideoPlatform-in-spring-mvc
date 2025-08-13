package com.mathplatform.service;

import com.mathplatform.dao.UserPaymentDAO;
import com.mathplatform.model.PaidUser;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
@Service
public class UserPaymentServiceImpl implements UserPaymentService {
@Autowired
    private UserPaymentDAO dao;

    public UserPaymentServiceImpl(UserPaymentDAO dao) {
        this.dao = dao;
    }

    @Override
    public List<PaidUser> getPaidUsers() {
        return dao.getPaidUsers();
    }

    @Override
    public List<PaidUser> getUnpaidUsers() {
        return dao.getUnpaidUsers();
    }
}

