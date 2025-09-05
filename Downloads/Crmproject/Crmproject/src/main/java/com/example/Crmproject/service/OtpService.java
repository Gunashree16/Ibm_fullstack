package com.example.Crmproject.service;

import com.example.Crmproject.entity.OtpEntity;
import com.example.Crmproject.repo.OtpRepository;
import jakarta.transaction.Transactional;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.Optional;

@Service
public class OtpService {

    @Autowired
    private OtpRepository otpRepository;

    @Autowired
    private JavaMailSender mailSender; // ✅ Inject mail sender

    public String generateOtp() {
        return String.valueOf((int)(Math.random() * 900000) + 100000); // 6-digit OTP
    }

    @Transactional
    public void createOrUpdateOtp(String email) {
        String otp = generateOtp();
        LocalDateTime expiry = LocalDateTime.now().plusMinutes(5);

        Optional<OtpEntity> existing = otpRepository.findByEmail(email);
        if (existing.isPresent()) {
            OtpEntity otpEntity = existing.get();
            otpEntity.setOtp(otp);
            otpEntity.setExpiryTime(expiry);
            otpRepository.save(otpEntity);
        } else {
            otpRepository.save(new OtpEntity(email, otp, expiry));
        }

        // ✅ Send email
        sendOtpEmail(email, otp);
    }

    public boolean verifyOtp(String email, String enteredOtp) {
        Optional<OtpEntity> optional = otpRepository.findByEmail(email);

        if (optional.isEmpty()) return false;

        OtpEntity otp = optional.get();

        return otp.getOtp().equals(enteredOtp) && otp.getExpiryTime().isAfter(LocalDateTime.now());
    }

    public void deleteOtp(String email) {
        otpRepository.findByEmail(email).ifPresent(otpRepository::delete);
    }

    // ✅ Private method to send email
    private void sendOtpEmail(String toEmail, String otp) {
        SimpleMailMessage message = new SimpleMailMessage();
        message.setTo(toEmail);
        message.setSubject("CRM - Your OTP Code");
        message.setText("Your OTP for password reset is: " + otp + "\n\nValid for 5 minutes.");

        try {
            mailSender.send(message);
            System.out.println("✅ OTP email sent to: " + toEmail);
        } catch (Exception e) {
            System.err.println("❌ Failed to send OTP email: " + e.getMessage());
        }
    }
}
