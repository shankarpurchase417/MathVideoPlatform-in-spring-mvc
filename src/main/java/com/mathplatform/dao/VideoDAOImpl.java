package com.mathplatform.dao;

import com.mathplatform.model.Video;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;
import javax.sql.DataSource;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

@Repository
public class VideoDAOImpl implements VideoDAO {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    public VideoDAOImpl(DataSource dataSource) {
        this.jdbcTemplate = new JdbcTemplate(dataSource);
    }

    @Override
    public boolean saveVideo(Video video) {
        String sql = "INSERT INTO videos (title, description, class_level, video_type, file_path, uploaded_by) VALUES (?, ?, ?, ?, ?, ?)";
        int result = jdbcTemplate.update(sql, video.getTitle(), video.getDescription(), video.getClassLevel(),
                video.getVideoType(), video.getFilePath(), video.getUploadedBy());
        return result > 0;
    }

    @Override
    public List<Video> getAllVideos() {
        String sql = "SELECT * FROM videos";
        return jdbcTemplate.query(sql, getVideoMapper());
    }

    @Override
    public List<Video> getVideosByClassAndType(String classLevel, String videoType) {
        String sql = "SELECT * FROM videos WHERE class_level = ? AND video_type = ?";
        return jdbcTemplate.query(sql, getVideoMapper(), classLevel, videoType);
    }

    @Override
    public boolean deleteVideo(int id) {
        String sql = "DELETE FROM videos WHERE id = ?";
        return jdbcTemplate.update(sql, id) > 0;
    }

    private RowMapper<Video> getVideoMapper() {
        return (rs, rowNum) -> {
            Video v = new Video();
            v.setId(rs.getInt("id"));
            v.setTitle(rs.getString("title"));
            v.setDescription(rs.getString("description"));
            v.setClassLevel(rs.getString("class_level"));
            v.setVideoType(rs.getString("video_type"));
            v.setFilePath(rs.getString("file_path"));
            v.setUploadedBy(rs.getInt("uploaded_by"));
            return v;
        };
    }
    @Override
    public Video getVideoById(int id) {
        String sql = "SELECT * FROM videos WHERE id = ?";
        return jdbcTemplate.queryForObject(sql, getVideoMapper(), id);
    }

}

