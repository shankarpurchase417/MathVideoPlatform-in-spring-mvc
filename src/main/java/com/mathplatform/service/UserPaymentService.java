package com.mathplatform.service;

import com.mathplatform.model.PaidUser;
import java.util.List;

public interface UserPaymentService {
    List<PaidUser> getPaidUsers();
    List<PaidUser> getUnpaidUsers();
}

