package com.example.Crmproject.repo;


import org.springframework.data.jpa.repository.JpaRepository;

import com.example.Crmproject.entity.AdminEntity;

import java.util.Optional;

public interface AdminRepository extends JpaRepository<AdminEntity, Long> {
    Optional<AdminEntity> findByUsername(String username);
    Optional<AdminEntity> findByEmail(String email);
}
