package com.mathplatform.controller;

import com.mathplatform.model.User;
import com.mathplatform.service.UserService;
import javax.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/admin")
public class AdminController {

    @Autowired
    private UserService userService;

    @GetMapping("/login")
    public String showAdminLogin(Model model) {
        model.addAttribute("user", new User());
        return "adminLogin";
    }

    @PostMapping("/login")
    public String loginAdmin(@ModelAttribute("user") User user, HttpSession session, Model model) {
        User admin = userService.loginUser(user.getEmail(), user.getPassword());
        if (admin != null && "ADMIN".equals(admin.getRole())) {
            session.setAttribute("adminId", admin.getId());
            session.setAttribute("adminName", admin.getName());
            return "redirect:/admin/dashboard";
        } else {
            model.addAttribute("error", "Invalid Admin Credentials");
            return "adminLogin";
        }
    }

    @GetMapping("/dashboard")
    public String showAdminDashboard(HttpSession session, Model model) {
        if (session.getAttribute("adminId") == null) {
            return "redirect:/admin/login";
        }
        return "adminDashboard";
    }
    
    @RequestMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate(); // clears the user session
        return "adminLogin"; // redirects to home or login page
    }
}

