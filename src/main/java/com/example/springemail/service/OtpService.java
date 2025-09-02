package com.example.springemail.service;

import java.time.LocalDateTime;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.stereotype.Service;

import com.example.springemail.entity.OtpRequest;
import com.example.springemail.repo.OtpRequestRepository;

@Service
public class OtpService {

    @Autowired
    private OtpRequestRepository repository;

    @Autowired
    private EmailSenderService emailSenderService;

    public void generateAndSendOtp(String email) {
        String otp = String.valueOf((int)((Math.random() * 9000) + 1000)); // 4-digit OTP

        OtpRequest otpRequest = new OtpRequest();
        otpRequest.setEmail(email);
        otpRequest.setOtp(otp);
        otpRequest.setGeneratedAt(LocalDateTime.now());

        repository.save(otpRequest);

        String subject = "Your OTP Code";
        String body = "jeny your otp is: " + otp;

        emailSenderService.sendEmail(email, subject, body);
        
        
        

    }
}
