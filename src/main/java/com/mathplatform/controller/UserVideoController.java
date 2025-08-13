package com.mathplatform.controller;

import com.mathplatform.model.Video;
import com.mathplatform.service.VideoService;
import com.mathplatform.service.PaymentService;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;
import java.util.List;

@Controller
@RequestMapping("/user/videos")
public class UserVideoController {

    @Autowired
    private VideoService videoService;

    @Autowired
    private PaymentService paymentService;

    @GetMapping("/free")
    public String showFreeVideos(@RequestParam("class") String classLevel, Model model) {
        List<Video> videos = videoService.getVideosByClassAndType(classLevel, "FREE");
        model.addAttribute("videos", videos);
        model.addAttribute("classLevel", classLevel);
        return "userFreeVideos";
    }

    @GetMapping("/paid")
    public String showPaidVideos(@RequestParam("class") String classLevel, HttpSession session, Model model) {
        int userId = (int) session.getAttribute("userId");

        boolean isPaid = paymentService.hasUserPaidForClass(userId, classLevel);

        if (!isPaid) {
            model.addAttribute("classLevel", classLevel);
            return "redirect:/user/payments/pay?class=" + classLevel;
        }

        List<Video> videos = videoService.getVideosByClassAndType(classLevel, "PAID");
        model.addAttribute("videos", videos);
        model.addAttribute("classLevel", classLevel);
        return "userPaidVideos";
    }
}

