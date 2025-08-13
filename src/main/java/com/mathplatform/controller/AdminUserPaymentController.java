package com.mathplatform.controller;

import com.mathplatform.model.PaidUser;
import com.mathplatform.service.UserPaymentService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
@RequestMapping("/admin/users")
public class AdminUserPaymentController {

    @Autowired
    private UserPaymentService userPaymentService;

    @GetMapping("/report")
    public String viewAllUsers(Model model) {
        List<PaidUser> paidUsers = userPaymentService.getPaidUsers();
        List<PaidUser> unpaidUsers = userPaymentService.getUnpaidUsers();

        model.addAttribute("paidUsers", paidUsers);
        model.addAttribute("unpaidUsers", unpaidUsers);
        return "userPaymentReport";
    }
}

