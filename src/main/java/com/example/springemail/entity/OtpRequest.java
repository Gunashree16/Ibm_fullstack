package com.example.springemail.entity;

import jakarta.persistence.*;
import java.time.LocalDateTime;

@Entity
public class OtpRequest {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String email;

    private String otp;

    private LocalDateTime generatedAt;

    // 👉 Default constructor (required by JPA)
    public OtpRequest() {
    }

    // 👉 All-args constructor
    public OtpRequest(Long id, String email, String otp, LocalDateTime generatedAt) {
        this.id = id;
        this.email = email;
        this.otp = otp;
        this.generatedAt = generatedAt;
    }

    // 👉 Getters and Setters
    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getOtp() {
        return otp;
    }

    public void setOtp(String otp) {
        this.otp = otp;
    }

    public LocalDateTime getGeneratedAt() {
        return generatedAt;
    }

    public void setGeneratedAt(LocalDateTime generatedAt) {
        this.generatedAt = generatedAt;
    }

   
    @Override
    public String toString() {
        return "OtpRequest{" +
                "id=" + id +
                ", email='" + email + '\'' +
                ", otp='" + otp + '\'' +
                ", generatedAt=" + generatedAt +
                '}';
    }
}
