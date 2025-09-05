package com.example.Crmproject.service;

import com.example.Crmproject.entity.AdminEntity;
import com.example.Crmproject.repo.AdminRepository;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.Optional;

@Service
public class AdminService {

	@Autowired
	private AdminRepository adminRepository;

    public Optional<AdminEntity> findByUsername(String username) {
        return adminRepository.findByUsername(username);
    }

    public Optional<AdminEntity> findByEmail(String email) {
        return adminRepository.findByEmail(email);
    }

    public void save(AdminEntity admin) {
        adminRepository.save(admin);
    }
    
    
    
}
