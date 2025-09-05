package com.example.Crmproject.controller;

import com.example.Crmproject.entity.AdminEntity;
import com.example.Crmproject.service.AdminService;
import com.example.Crmproject.service.OtpService;

import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.Optional;

@Controller
public class AdminController {

    @Autowired
    private AdminService adminService;

    @Autowired
    private OtpService otpService; // ✅ Added

    // Login
    @PostMapping("/admin-login")
    public String login(@RequestParam String username,
                        @RequestParam String password,
                        Model model,
                        HttpSession session) {
        Optional<AdminEntity> adminOpt = adminService.findByUsername(username);
        if (adminOpt.isPresent() && adminOpt.get().getPassword().equals(password)) {
            session.setAttribute("adminUser", adminOpt.get());
            return "redirect:/Admindashboard.jsp";
        } else {
            model.addAttribute("error", "Invalid credentials.");
            return "login";
        }
    }

    // Reset Password
    @PostMapping("/reset-password")
    public String resetPassword(@RequestParam("newPassword") String newPassword,
                                 @RequestParam("confirmPassword") String confirmPassword,
                                 HttpSession session) {

        String email = (String) session.getAttribute("emailForReset");

        if (email == null) {
            session.setAttribute("resetError", "Session expired. Please try again.");
            return "redirect:/forgot.jsp";
        }

        if (!newPassword.equals(confirmPassword)) {
            session.setAttribute("resetError", "Passwords do not match.");
            return "redirect:/reset.jsp";
        }

        Optional<AdminEntity> adminOpt = adminService.findByEmail(email);
        if (adminOpt.isPresent()) {
            AdminEntity admin = adminOpt.get();
            admin.setPassword(newPassword);
            adminService.save(admin);

            session.removeAttribute("emailForReset");
            session.setAttribute("resetSuccess", "Password successfully updated.");
            return "redirect:/reset.jsp";
        } else {
            session.setAttribute("resetError", "User not found.");
            return "redirect:/reset.jsp";
        }
    }

    // Logout
    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/logout.jsp";
    }
    
    
    @PostMapping("/process-forgot-password")
    public String processForgotPassword(@RequestParam("usernameOrEmail") String email, HttpSession session) {
        System.out.println("Received email: " + email);
        session.setAttribute("emailForReset", email);

        otpService.createOrUpdateOtp(email); // Don't check DB for now

        return "redirect:/otp.jsp";
    }


    @PostMapping("/admin-register")
    public String registerAdmin(@RequestParam("username") String username,
                                @RequestParam("email") String email,
                                @RequestParam("password") String password,
                                HttpSession session) {

        Optional<AdminEntity> existingByUsername = adminService.findByUsername(username);
        Optional<AdminEntity> existingByEmail = adminService.findByEmail(email);

        if (existingByUsername.isPresent()) {
            session.setAttribute("registerError", "Username already exists.");
            return "redirect:/register.jsp";
        }

        if (existingByEmail.isPresent()) {
            session.setAttribute("registerError", "Email already registered.");
            return "redirect:/register.jsp";
        }

        AdminEntity admin = new AdminEntity();
        admin.setUsername(username);
        admin.setEmail(email);
        admin.setPassword(password); // Consider hashing

        adminService.save(admin);
        session.setAttribute("registerSuccess", "Registration successful. Please log in.");
        System.out.println("New admin registered: " + username);
        
        return "redirect:/login.jsp"; // Make sure this is correct
    }

}
