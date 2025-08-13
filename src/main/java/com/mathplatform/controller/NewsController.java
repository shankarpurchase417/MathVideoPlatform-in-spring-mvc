package com.mathplatform.controller;

import com.mathplatform.service.NewsService;
import com.mathplatform.model.News;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;
import java.util.List;

@Controller
public class NewsController {

    @Autowired
    private NewsService newsService;

    @GetMapping("/news")
    public String publicNewsPage(Model model) {
        List<News> newsList = newsService.getAllNews();
        model.addAttribute("newsList", newsList);
        return "news";
    }

    @GetMapping("/admin/news/manage")
    public String manageNewsPage(Model model, HttpSession session) {
        if (session.getAttribute("adminId") == null) return "redirect:/admin/login";
        model.addAttribute("newsList", newsService.getAllNews());
        return "adminManageNews";
    }

    @PostMapping("/admin/news/add")
    public String addNews(@RequestParam("title") String title, HttpSession session) {
        if (session.getAttribute("adminId") == null) return "redirect:/admin/login";
        newsService.addNews(title);
        return "redirect:/admin/news/manage";
    }

    @GetMapping("/admin/news/delete/{id}")
    public String deleteNews(@PathVariable("id") int id, HttpSession session) {
        if (session.getAttribute("adminId") == null) return "redirect:/admin/login";
        newsService.deleteNews(id);
        return "redirect:/admin/news/manage";
    }
}

