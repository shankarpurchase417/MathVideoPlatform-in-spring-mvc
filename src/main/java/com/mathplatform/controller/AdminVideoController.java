package com.mathplatform.controller;


import com.mathplatform.model.Video;
import com.mathplatform.service.VideoService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import javax.servlet.ServletContext;
import javax.servlet.http.HttpSession;
import java.io.File;
import java.io.IOException;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@Controller
@RequestMapping("/admin/video")
public class AdminVideoController {

    @Autowired
    private VideoService videoService;

    @Autowired
    private ServletContext context;

    @GetMapping("/upload")
    public String showUploadForm(Model model) {
        model.addAttribute("video", new Video());
        return "uploadVideo";
    }

    @PostMapping("/upload")
    public String uploadVideo(@ModelAttribute("video") Video video,
                              @RequestParam("videoFile") MultipartFile file,
                              HttpSession session,
                              Model model) {

        try {
            // Format: class6, class7 etc.
            String classFolder = video.getClassLevel().toLowerCase().replaceAll("\\s+", "");
            String videoType = video.getVideoType().toLowerCase();
            String originalFileName = file.getOriginalFilename().replaceAll("\\s+", "_");

            // ✅ Upload path: /resources/videos/free/class6/
            String uploadPath = context.getRealPath("/resources/videos/" + videoType + "/" + classFolder);
            File dir = new File(uploadPath);
            if (!dir.exists()) dir.mkdirs();

            String fullPath = uploadPath + File.separator + originalFileName;
            file.transferTo(new File(fullPath));

            // ✅ Save file path relative to context root
            String savedPath = "resources/videos/" + videoType + "/" + classFolder + "/" + originalFileName;
            video.setFilePath(savedPath);

            // Set uploaded by admin ID
            video.setUploadedBy((Integer) session.getAttribute("adminId"));

            boolean success = videoService.uploadVideo(video);
            if (success) {
                model.addAttribute("msg", "✅ Video uploaded successfully.");
            } else {
                model.addAttribute("error", "❌ Failed to upload video.");
            }
        } catch (IOException e) {
            model.addAttribute("error", "❌ Error saving file: " + e.getMessage());
        }

        return "uploadVideo";
    }
    
    @GetMapping("/manage")
    public String manageVideos(Model model, HttpSession session) {
        if (session.getAttribute("adminId") == null) {
            return "redirect:/admin/login";
        }
        model.addAttribute("videos", videoService.getAllVideos());
        return "manageVideos";
    }

    @GetMapping("/delete/{id}")
    public String deleteVideo(@PathVariable("id") int id) {
        videoService.deleteVideo(id);
        return "redirect:/admin/video/manage";
    }
    
    
    @GetMapping("/stats")
    public String showVideoStats(Model model) {
        List<Video> allVideos = videoService.getAllVideos();

        long total = allVideos.size();
        long freeCount = allVideos.stream().filter(v -> "FREE".equalsIgnoreCase(v.getVideoType())).count();
        long paidCount = allVideos.stream().filter(v -> "PAID".equalsIgnoreCase(v.getVideoType())).count();

        Map<String, Long> classWiseCount = allVideos.stream()
            .collect(Collectors.groupingBy(Video::getClassLevel, Collectors.counting()));

        List<Video> recentVideos = allVideos.stream()
            .sorted((v1, v2) -> Integer.compare(v2.getId(), v1.getId()))
            .limit(5)
            .collect(Collectors.toList());

        model.addAttribute("total", total);
        model.addAttribute("freeCount", freeCount);
        model.addAttribute("paidCount", paidCount);
        model.addAttribute("classWiseCount", classWiseCount);
        model.addAttribute("recentVideos", recentVideos);

        return "videoStats";
    }


}



