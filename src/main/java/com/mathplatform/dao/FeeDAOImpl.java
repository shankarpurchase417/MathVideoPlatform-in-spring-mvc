package com.mathplatform.dao;

import com.mathplatform.model.Fee;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import javax.sql.DataSource;
import java.util.List;
@Repository
public class FeeDAOImpl implements FeeDAO {
	
@Autowired
    private JdbcTemplate jdbcTemplate;

    public FeeDAOImpl(DataSource dataSource) {
        this.jdbcTemplate = new JdbcTemplate(dataSource);
    }

    @Override
    public List<Fee> getAllFees() {
        String sql = "SELECT * FROM fees";
        return jdbcTemplate.query(sql, (rs, rowNum) -> {
            Fee f = new Fee();
            f.setClassLevel(rs.getString("class_level"));
            f.setAmount(rs.getDouble("amount"));
            return f;
        });
    }

    @Override
    public boolean updateFee(String classLevel, double amount) {
        String sql = "UPDATE fees SET amount = ? WHERE class_level = ?";
        return jdbcTemplate.update(sql, amount, classLevel) > 0;
    }

    @Override
    public double getFeeForClass(String classLevel) {
        String sql = "SELECT amount FROM fees WHERE class_level = ?";
        return jdbcTemplate.queryForObject(sql, Double.class, classLevel);
    }
}

