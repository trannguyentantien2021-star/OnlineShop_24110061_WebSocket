package com.uteshop.repository;

import com.uteshop.entity.UserRole_24110061;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public interface UserRoleRepository_24110061 extends JpaRepository<UserRole_24110061, Integer> {
    Optional<UserRole_24110061> findByRoleName(String roleName);
}
