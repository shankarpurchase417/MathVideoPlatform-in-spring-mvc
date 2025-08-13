package com.mathplatform.service;

import com.mathplatform.dao.NewsDAO;
import com.mathplatform.model.News;
import com.mathplatform.service.NewsService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class NewsServiceImpl implements NewsService {

    @Autowired
    private NewsDAO newsDAO;

    @Override
    public void addNews(String title) {
        newsDAO.addNews(title);
    }

    @Override
    public List<News> getAllNews() {
        return newsDAO.getAllNews();
    }

    @Override
    public void deleteNews(int id) {
        newsDAO.deleteNews(id);
    }
}

