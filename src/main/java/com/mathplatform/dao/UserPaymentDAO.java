package com.mathplatform.dao;

import java.util.List;
import com.mathplatform.model.PaidUser;

public interface UserPaymentDAO {
    List<PaidUser> getPaidUsers();
    List<PaidUser> getUnpaidUsers();
}

