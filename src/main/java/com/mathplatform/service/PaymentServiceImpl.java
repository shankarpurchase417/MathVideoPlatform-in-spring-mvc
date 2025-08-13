package com.mathplatform.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;
import org.springframework.stereotype.Service;

import javax.sql.DataSource;
import com.mathplatform.model.Payment;
import java.sql.Timestamp;

@Service
public class PaymentServiceImpl implements PaymentService {
	
@Autowired
    private JdbcTemplate jdbcTemplate;

    public PaymentServiceImpl(DataSource dataSource) {
        this.jdbcTemplate = new JdbcTemplate(dataSource);
    }

    @Override
    public void savePayment(Payment payment) {
        String sql = "INSERT INTO payments (user_id, class_level, amount, payment_status, payment_time, gateway_payment_id) VALUES (?, ?, ?, ?, ?, ?)";
        jdbcTemplate.update(sql, payment.getUserId(), payment.getClassLevel(), payment.getAmount(),
                payment.getStatus(), Timestamp.valueOf(payment.getPaymentTime()), payment.getGatewayPaymentId());
    }


    @Override
    public boolean hasUserPaidForClass(int userId, String classLevel) {
        String sql = "SELECT COUNT(*) FROM payments WHERE user_id = ? AND class_level = ? AND payment_status = 'SUCCESS'";
        Integer count = jdbcTemplate.queryForObject(sql, Integer.class, userId, classLevel);
        return count != null && count > 0;
    }
}

