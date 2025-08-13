package com.mathplatform.dao;

import com.mathplatform.dao.NewsDAO;
import com.mathplatform.model.News;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

@Repository
public class NewsDAOImpl implements NewsDAO {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    private RowMapper<News> newsRowMapper = new RowMapper<News>() {
        public News mapRow(ResultSet rs, int rowNum) throws SQLException {
            News news = new News();
            news.setId(rs.getInt("id"));
            news.setTitle(rs.getString("title"));
            news.setCreatedAt(rs.getTimestamp("created_at"));
            return news;
        }
    };

    @Override
    public void addNews(String title) {
        String sql = "INSERT INTO news (title) VALUES (?)";
        jdbcTemplate.update(sql, title);
    }

    @Override
    public List<News> getAllNews() {
        return jdbcTemplate.query("SELECT * FROM news ORDER BY created_at DESC", newsRowMapper);
    }

    @Override
    public void deleteNews(int id) {
        jdbcTemplate.update("DELETE FROM news WHERE id = ?", id);
    }
}
