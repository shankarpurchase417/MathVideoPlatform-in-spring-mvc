package com.mathplatform.service;

import com.mathplatform.model.Payment;

public interface PaymentService {
    void savePayment(Payment payment);
    boolean hasUserPaidForClass(int userId, String classLevel);
}

