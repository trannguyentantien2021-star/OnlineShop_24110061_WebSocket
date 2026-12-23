package com.uteshop.service;

import com.uteshop.entity.User_24110061;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

import java.util.Optional;

public interface UserService_24110061 {

    Optional<User_24110061> authenticate(String username, String password);

    User_24110061 register(User_24110061 user);

    Page<User_24110061> findAll(String keyword, Pageable pageable);

    Optional<User_24110061> findById(Integer userId);

    User_24110061 save(User_24110061 user);

    void deleteById(Integer userId);
}
