package com.mathplatform.service;

import com.mathplatform.dao.FeeDAO;
import com.mathplatform.model.Fee;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class FeeServiceImpl implements FeeService {
	
@Autowired
    private FeeDAO feeDAO;

    public FeeServiceImpl(FeeDAO feeDAO) {
        this.feeDAO = feeDAO;
    }

    @Override
    public List<Fee> getAllFees() {
        return feeDAO.getAllFees();
    }

    @Override
    public boolean updateFee(String classLevel, double amount) {
        return feeDAO.updateFee(classLevel, amount);
    }

    @Override
    public double getFeeForClass(String classLevel) {
        return feeDAO.getFeeForClass(classLevel);
    }
}

