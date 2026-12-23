package com.uteshop.service.impl;

import com.uteshop.entity.UserRole_24110061;
import com.uteshop.entity.User_24110061;
import com.uteshop.repository.UserRepository_24110061;
import com.uteshop.repository.UserRoleRepository_24110061;
import com.uteshop.service.UserService_24110061;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Optional;

@Service
@Transactional
public class UserServiceImpl_24110061 implements UserService_24110061 {

    private final UserRepository_24110061 userRepository;
    private final UserRoleRepository_24110061 userRoleRepository;

    public UserServiceImpl_24110061(UserRepository_24110061 userRepository,
                                    UserRoleRepository_24110061 userRoleRepository) {
        this.userRepository = userRepository;
        this.userRoleRepository = userRoleRepository;
    }

    @Override
    @Transactional(readOnly = true)
    public Optional<User_24110061> authenticate(String username, String password) {
        if (username == null || password == null) {
            return Optional.empty();
        }
        Optional<User_24110061> userOpt = userRepository.findByUsername(username.trim());
        if (userOpt.isPresent() && password.equals(userOpt.get().getPassword())) {
            return userOpt;
        }
        return Optional.empty();
    }

    @Override
    public User_24110061 register(User_24110061 user) {
        if (userRepository.existsByUsername(user.getUsername())) {
            throw new IllegalArgumentException("Tên đăng nhập đã tồn tại!");
        }
        if (user.getRole() == null) {
            UserRole_24110061 userRole = userRoleRepository.findByRoleName("USER")
                    .orElseThrow(() -> new IllegalStateException("Chưa có role USER"));
            user.setRole(userRole);
        }
        if (user.getStatus() == null) {
            user.setStatus(1);
        }
        return userRepository.save(user);
    }

    @Override
    @Transactional(readOnly = true)
    public Page<User_24110061> findAll(String keyword, Pageable pageable) {
        if (keyword != null && !keyword.trim().isEmpty()) {
            String kw = keyword.trim();
            return userRepository.findByUsernameContainingIgnoreCaseOrFullnameContainingIgnoreCase(kw, kw, pageable);
        }
        return userRepository.findAll(pageable);
    }

    @Override
    @Transactional(readOnly = true)
    public Optional<User_24110061> findById(Integer userId) {
        return userRepository.findById(userId);
    }

    @Override
    public User_24110061 save(User_24110061 user) {
        return userRepository.save(user);
    }

    @Override
    public void deleteById(Integer userId) {
        userRepository.deleteById(userId);
    }
}
