package com.mathplatform.controller;

import com.mathplatform.model.Fee;
import com.mathplatform.service.FeeService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
@RequestMapping("/admin/fees")
public class AdminFeeController {

    @Autowired
    private FeeService feeService;

    @GetMapping("/manage")
    public String manageFees(Model model) {
        List<Fee> feeList = feeService.getAllFees();
        model.addAttribute("fees", feeList);
        return "manageFees";
    }

    @PostMapping("/update")
    public String updateFee(@RequestParam("classLevel") String classLevel,
                            @RequestParam("amount") double amount) {
        feeService.updateFee(classLevel, amount);
        return "redirect:/admin/fees/manage";
    }
}

