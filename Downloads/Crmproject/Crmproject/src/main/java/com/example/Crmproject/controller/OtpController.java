package com.example.Crmproject.controller;

import com.example.Crmproject.service.AdminService;
import com.example.Crmproject.service.OtpService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

@Controller
public class OtpController {

    @Autowired
    private OtpService otpService;

    @Autowired
    private AdminService adminService;

    // Step 1: Send OTP
    @PostMapping("/forgot-password")
    public String sendOtp(@RequestParam String email, HttpSession session) {
        if (adminService.findByEmail(email).isPresent()) {
            otpService.createOrUpdateOtp(email); // also sends email
            session.setAttribute("emailForReset", email);
            return "redirect:/otp.jsp";
        } else {
            session.setAttribute("resetError", "Email not found.");
            return "redirect:/forgot.jsp";
        }
    }

    // Step 2: Verify OTP
    @PostMapping("/verify-forgot-otp")
    public String verifyOtp(@RequestParam("otp") String otpInput, HttpSession session) {
        String email = (String) session.getAttribute("emailForReset");

        if (email != null && otpService.verifyOtp(email, otpInput)) {
            otpService.deleteOtp(email); // Clean up
            return "redirect:/reset.jsp";
        } else {
            session.setAttribute("otpError", "Invalid or expired OTP.");
            return "redirect:/otp.jsp";
        }
    }
}
