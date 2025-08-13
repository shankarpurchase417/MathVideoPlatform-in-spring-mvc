package com.mathplatform.controller;

import com.mathplatform.model.Payment;
import com.mathplatform.service.FeeService;
import com.mathplatform.service.PaymentService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import javax.servlet.http.HttpSession;
import java.time.LocalDateTime;

@Controller
@RequestMapping("/user/payments")
public class PaymentController {

    @Autowired
    private PaymentService paymentService;
    @Autowired
    private FeeService feeService;

    @GetMapping("/pay")
    public String payForm(@RequestParam("class") String classLevel, HttpSession session, Model model) {
        session.setAttribute("selectedClass", classLevel);
        String userEmail= (String)session.getAttribute("userEmail");
        session.setAttribute("userEmail", userEmail);
        model.addAttribute("classLevel", classLevel);
     // ✅ fetch fee dynamically from DB
        double amount = feeService.getFeeForClass(classLevel);
        model.addAttribute("amount", amount); // ✅ pass fee to JSP
        return "pay";
    }

    @GetMapping("/confirm")
    public String confirmPayment(@RequestParam("paymentId") String paymentId,
                                 @RequestParam("classLevel") String classLevel,
                                 @RequestParam("amount") double amount,
                                 HttpSession session, Model model) {

        int userId = (int) session.getAttribute("userId");
        

        Payment payment = new Payment();
        payment.setUserId(userId);
        payment.setAmount(amount);
        payment.setClassLevel(classLevel);
        payment.setStatus("SUCCESS");
        payment.setPaymentTime(LocalDateTime.now());
        payment.setGatewayPaymentId(paymentId); // Razorpay ID

        paymentService.savePayment(payment);
        session.setAttribute("lastPayment", payment);

        return "redirect:/user/payments/receipt";
    }

    @GetMapping("/receipt")
    public String showReceipt(HttpSession session, Model model) {
        Payment payment = (Payment) session.getAttribute("lastPayment");
        model.addAttribute("payment", payment);
        return "receipt";
    }
}


