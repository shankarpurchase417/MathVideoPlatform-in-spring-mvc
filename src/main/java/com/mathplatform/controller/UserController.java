package com.mathplatform.controller;

import com.mathplatform.model.User;
import com.mathplatform.service.EmailService;
import com.mathplatform.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;

@Controller
@RequestMapping("/user")
public class UserController {

    @Autowired
    private UserService userService;

    @Autowired
    private EmailService emailService;

    // Registration Page
    @GetMapping("/register")
    public String showRegisterForm(Model model) {
        model.addAttribute("user", new User());
        return "userRegister";
    }

    // Registration with OTP
    @PostMapping("/register")
    public String registerUser(@ModelAttribute("user") User user, Model model, HttpSession session) {
        if (userService.checkEmailExists(user.getEmail())) {
            model.addAttribute("error", "Email already exists!");
            return "userRegister";
        }

        String otp = String.valueOf((int)((Math.random() * 900000) + 100000));
        session.setAttribute("otp", otp);
        session.setAttribute("tempUser", user);
        session.setAttribute("resetOtp", null); // Important to clear reset mode

        if (emailService.sendOtpEmail(user.getEmail(), otp)) {
            model.addAttribute("email", user.getEmail());
            return "verifyOtp";
        } else {
            model.addAttribute("error", "Failed to send OTP.");
            return "userRegister";
        }
    }

    // OTP Verification (Registration)
    @PostMapping("/verifyOtp")
    public String verifyOtp(@RequestParam("otp") String otp, HttpSession session, Model model) {
        String sessionOtp = (String) session.getAttribute("otp");
        User tempUser = (User) session.getAttribute("tempUser");

        if (otp.equals(sessionOtp)) {
            userService.registerUser(tempUser);
            session.removeAttribute("otp");
            session.removeAttribute("tempUser");
            model.addAttribute("msg", "Registration successful! Please login.");
            return "redirect:/user/login";
        } else {
            model.addAttribute("error", "Invalid OTP");
            model.addAttribute("email", tempUser.getEmail());
            return "verifyOtp";
        }
    }

    // Login Page
    @GetMapping("/login")
    public String showLoginForm(Model model) {
        model.addAttribute("user", new User());
        return "userLogin";
    }

    @PostMapping("/login")
    public String loginUser(@ModelAttribute("user") User user, HttpSession session, Model model) {
        User loggedIn = userService.loginUser(user.getEmail(), user.getPassword());
        if (loggedIn != null) {
            session.setAttribute("userId", loggedIn.getId());
            session.setAttribute("userName", loggedIn.getName());
            session.setAttribute("userEmail", loggedIn.getEmail());
            return "redirect:/user/dashboard";
        } else {
            model.addAttribute("error", "Invalid credentials");
            return "userLogin";
        }
    }

    // Forgot Password Request Page
    @GetMapping("/forgot")
    public String showForgotForm() {
        return "ForgotPassword";
    }

    // OTP Send for Forgot Password
    @PostMapping("/forgot")
    public String processForgot(@RequestParam("email") String email, HttpSession session, Model model) {
        if (!userService.checkEmailExists(email)) {
            model.addAttribute("error", "Email not registered!");
            return "ForgotPassword";
        }

        String otp = String.valueOf((int)((Math.random() * 900000) + 100000));
        session.setAttribute("otp", otp);
        session.setAttribute("resetEmail", email);
        session.setAttribute("resetOtp", true); // Flag for password reset

        if (emailService.sendOtpEmail(email, otp)) {
            model.addAttribute("email", email);
            return "verifyOtp";
        } else {
            model.addAttribute("error", "Failed to send OTP");
            return "ForgotPassword";
        }
    }

    // OTP Verification for Password Reset
    @PostMapping("/verifyResetOtp")
    public String verifyResetOtp(@RequestParam("otp") String otp, HttpSession session, Model model) {
        String sessionOtp = (String) session.getAttribute("otp");
        if (otp.equals(sessionOtp)) {
            return "ResetPassword";
        } else {
            model.addAttribute("error", "Invalid OTP");
            model.addAttribute("email", session.getAttribute("resetEmail"));
            return "verifyOtp";
        }
    }

    // Save new password
    @PostMapping("/resetPassword")
    public String resetPassword(@RequestParam("password") String password, HttpSession session, Model model) {
        String email = (String) session.getAttribute("resetEmail");
        if (email != null && userService.updatePassword(email, password)) {
            session.removeAttribute("otp");
            session.removeAttribute("resetEmail");
            session.removeAttribute("resetOtp");
            model.addAttribute("msg", "Password reset successfully.");
            return "redirect:/user/login";
        } else {
            model.addAttribute("error", "Something went wrong.");
            return "ResetPassword";
        }
    }
 // Resend OTP
    @GetMapping("/resendOtp")
    public String resendOtp(HttpSession session, Model model) {
        User tempUser = (User) session.getAttribute("tempUser");
        if (tempUser == null) return "redirect:/user/register";

        String otp = String.valueOf((int)((Math.random() * 900000) + 100000));
        session.setAttribute("otp", otp);
        session.setAttribute("otpTime", System.currentTimeMillis());

        boolean sent = emailService.sendOtpEmail(tempUser.getEmail(), otp);
        model.addAttribute("email", tempUser.getEmail());

        if (sent) model.addAttribute("msg", "OTP resent successfully.");
        else model.addAttribute("error", "Failed to resend OTP.");

        return "verifyOtp";
    }

    @GetMapping("/dashboard")
    public String showDashboard() {
        return "userDashboard";
    }

    @RequestMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/user/login";
    }
}




