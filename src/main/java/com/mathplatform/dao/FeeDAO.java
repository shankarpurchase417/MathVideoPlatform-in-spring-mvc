package com.mathplatform.dao;
import com.mathplatform.model.Fee;
import java.util.List;

public interface FeeDAO {
    List<Fee> getAllFees();
    boolean updateFee(String classLevel, double amount);
    double getFeeForClass(String classLevel);
}

