package com.uteshop.controller;

import com.uteshop.entity.User_24110061;
import com.uteshop.service.UserService_24110061;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.Optional;

@Controller
public class AuthController_24110061 {

    private final UserService_24110061 userService;

    public AuthController_24110061(UserService_24110061 userService) {
        this.userService = userService;
    }

    @GetMapping("/login")
    public String showLogin(@RequestParam(required = false) String error,
                            @RequestParam(required = false) String logout,
                            @RequestParam(required = false) String registered,
                            HttpSession session,
                            Model model) {
        if (session.getAttribute("currentUser") != null) {
            return redirectByRole((User_24110061) session.getAttribute("currentUser"));
        }
        if ("required".equals(error)) {
            model.addAttribute("error", "Vui lòng đăng nhập để tiếp tục.");
        }
        if (logout != null) {
            model.addAttribute("success", "Bạn đã đăng xuất thành công.");
        }
        if (registered != null) {
            model.addAttribute("success", "Đăng ký tài khoản thành công! Vui lòng đăng nhập.");
        }
        return "auth/login";
    }

    @PostMapping("/login")
    public String handleLogin(@RequestParam String username,
                              @RequestParam String password,
                              HttpSession session,
                              RedirectAttributes redirectAttributes) {
        Optional<User_24110061> userOpt = userService.authenticate(username, password);
        if (userOpt.isPresent()) {
            User_24110061 user = userOpt.get();
            session.setAttribute("currentUser", user);
            return redirectByRole(user);
        }
        redirectAttributes.addFlashAttribute("error", "Tên đăng nhập hoặc mật khẩu không chính xác!");
        redirectAttributes.addFlashAttribute("username", username);
        return "redirect:/login";
    }

    @GetMapping("/register")
    public String showRegister(HttpSession session, Model model) {
        if (session.getAttribute("currentUser") != null) {
            return "redirect:/home";
        }
        model.addAttribute("user", new User_24110061());
        return "auth/register";
    }

    @PostMapping("/register")
    public String handleRegister(@ModelAttribute User_24110061 user,
                                 @RequestParam String confirmPassword,
                                 Model model) {
        if (user.getUsername() == null || user.getUsername().isBlank() ||
            user.getPassword() == null || user.getPassword().isBlank()) {
            model.addAttribute("error", "Tên đăng nhập và mật khẩu không được để trống!");
            model.addAttribute("user", user);
            return "auth/register";
        }
        if (!user.getPassword().equals(confirmPassword)) {
            model.addAttribute("error", "Mật khẩu xác nhận không khớp!");
            model.addAttribute("user", user);
            return "auth/register";
        }
        try {
            userService.register(user);
            return "redirect:/login?registered=true";
        } catch (IllegalArgumentException ex) {
            model.addAttribute("error", ex.getMessage());
            model.addAttribute("user", user);
            return "auth/register";
        }
    }

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login?logout=true";
    }

    private String redirectByRole(User_24110061 user) {
        if (user.getRole() != null) {
            String roleName = user.getRole().getRoleName();
            if ("ADMIN".equalsIgnoreCase(roleName)) {
                return "redirect:/admin";
            }
            if ("SELLER".equalsIgnoreCase(roleName)) {
                return "redirect:/seller/home";
            }
        }
        return "redirect:/home";
    }
}
