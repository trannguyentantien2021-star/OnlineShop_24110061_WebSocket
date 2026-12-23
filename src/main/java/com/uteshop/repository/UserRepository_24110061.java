package com.uteshop.repository;

import com.uteshop.entity.User_24110061;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public interface UserRepository_24110061 extends JpaRepository<User_24110061, Integer> {

    Optional<User_24110061> findByUsername(String username);

    boolean existsByUsername(String username);

    Page<User_24110061> findByUsernameContainingIgnoreCaseOrFullnameContainingIgnoreCase(
            String username, String fullname, Pageable pageable);
}
