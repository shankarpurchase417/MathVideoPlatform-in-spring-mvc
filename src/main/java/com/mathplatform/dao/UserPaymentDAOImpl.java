package com.mathplatform.dao;

import com.mathplatform.model.PaidUser;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import javax.sql.DataSource;
import java.util.List;
@Repository
public class UserPaymentDAOImpl implements UserPaymentDAO {
	
@Autowired
    private JdbcTemplate jdbcTemplate;

    public UserPaymentDAOImpl(DataSource dataSource) {
        this.jdbcTemplate = new JdbcTemplate(dataSource);
    }

    @Override
    public List<PaidUser> getPaidUsers() {
        String sql = "SELECT u.name, u.email, p.class_level, p.amount, p.payment_time " +
                     "FROM users u JOIN payments p ON u.id = p.user_id " +
                     "WHERE p.payment_status = 'SUCCESS'";
        return jdbcTemplate.query(sql, (rs, rowNum) -> {
            PaidUser user = new PaidUser();
            user.setName(rs.getString("name"));
            user.setEmail(rs.getString("email"));
            user.setClassLevel(rs.getString("class_level"));
            user.setAmount(rs.getDouble("amount"));
            user.setPaymentTime(rs.getTimestamp("payment_time").toLocalDateTime());
            return user;
        });
    }

    @Override
    public List<PaidUser> getUnpaidUsers() {
        String sql = "SELECT name, email FROM users WHERE id NOT IN " +
                     "(SELECT user_id FROM payments WHERE payment_status = 'SUCCESS')";
        return jdbcTemplate.query(sql, (rs, rowNum) -> {
            PaidUser user = new PaidUser();
            user.setName(rs.getString("name"));
            user.setEmail(rs.getString("email"));
            user.setClassLevel("-");
            user.setAmount(0.0);
            user.setPaymentTime(null);
            return user;
        });
    }
}

