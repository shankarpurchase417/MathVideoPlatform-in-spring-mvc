package com.mathplatform.service;

import com.mathplatform.model.Fee;
import java.util.List;

import org.springframework.stereotype.Service;

@Service
public interface FeeService {
    List<Fee> getAllFees();
    boolean updateFee(String classLevel, double amount);
    double getFeeForClass(String classLevel);
}

