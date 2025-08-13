package com.mathplatform.service;

import java.util.List;
import com.mathplatform.model.News;

public interface NewsService {
    void addNews(String title);
    List<News> getAllNews();
    void deleteNews(int id);
}

