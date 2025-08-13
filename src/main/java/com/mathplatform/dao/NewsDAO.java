package com.mathplatform.dao;

import java.util.List;
import com.mathplatform.model.News;

public interface NewsDAO {
    void addNews(String title);
    List<News> getAllNews();
    void deleteNews(int id);
}

