package com.uteshop.controller;

import com.uteshop.entity.User_24110061;
import com.uteshop.repository.SellerRepository_24110061;
import com.uteshop.repository.UserRoleRepository_24110061;
import com.uteshop.service.UserService_24110061;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.Optional;

@Controller
@RequestMapping("/admin/users")
public class AdminUserController_24110061 {

    private final UserService_24110061 userService;
    private final UserRoleRepository_24110061 roleRepository;
    private final SellerRepository_24110061 sellerRepository;

    public AdminUserController_24110061(UserService_24110061 userService,
                                        UserRoleRepository_24110061 roleRepository,
                                        SellerRepository_24110061 sellerRepository) {
        this.userService = userService;
        this.roleRepository = roleRepository;
        this.sellerRepository = sellerRepository;
    }

    @GetMapping
    public String listUsers(@RequestParam(required = false, defaultValue = "") String keyword,
                            @RequestParam(defaultValue = "0") int page,
                            @RequestParam(defaultValue = "5") int size,
                            Model model) {
        Page<User_24110061> userPage = userService.findAll(
                keyword, PageRequest.of(Math.max(page, 0), size, Sort.by("userId").ascending()));
        model.addAttribute("userPage", userPage);
        model.addAttribute("keyword", keyword);
        model.addAttribute("currentPage", page);
        return "admin/user/list";
    }

    @GetMapping("/detail/{id}")
    public String viewUser(@PathVariable Integer id, RedirectAttributes redirectAttributes, Model model) {
        Optional<User_24110061> userOpt = userService.findById(id);
        if (userOpt.isEmpty()) {
            redirectAttributes.addFlashAttribute("error", "Không tìm thấy người dùng!");
            return "redirect:/admin/users";
        }
        model.addAttribute("user", userOpt.get());
        return "admin/user/detail";
    }

    @GetMapping("/create")
    public String showCreateForm(Model model) {
        model.addAttribute("user", new User_24110061());
        model.addAttribute("roles", roleRepository.findAll());
        model.addAttribute("sellers", sellerRepository.findAll());
        model.addAttribute("pageTitle", "Thêm Người dùng mới");
        return "admin/user/form";
    }

    @GetMapping("/edit/{id}")
    public String showEditForm(@PathVariable Integer id, RedirectAttributes redirectAttributes, Model model) {
        Optional<User_24110061> userOpt = userService.findById(id);
        if (userOpt.isEmpty()) {
            redirectAttributes.addFlashAttribute("error", "Không tìm thấy người dùng!");
            return "redirect:/admin/users";
        }
        model.addAttribute("user", userOpt.get());
        model.addAttribute("roles", roleRepository.findAll());
        model.addAttribute("sellers", sellerRepository.findAll());
        model.addAttribute("pageTitle", "Cập nhật Người dùng");
        return "admin/user/form";
    }

    @PostMapping("/save")
    public String saveUser(@ModelAttribute User_24110061 user,
                           @RequestParam Integer roleId,
                           @RequestParam(required = false) Integer sellerId,
                           RedirectAttributes redirectAttributes) {
        roleRepository.findById(roleId).ifPresent(user::setRole);
        if (sellerId != null && sellerId > 0) {
            sellerRepository.findById(sellerId).ifPresent(user::setSeller);
        } else {
            user.setSeller(null);
        }

        if (user.getUserId() != null) {
            Optional<User_24110061> existingOpt = userService.findById(user.getUserId());
            if (existingOpt.isPresent()) {
                User_24110061 existing = existingOpt.get();
                existing.setUsername(user.getUsername());
                existing.setFullname(user.getFullname());
                existing.setEmail(user.getEmail());
                existing.setPhone(user.getPhone());
                existing.setStatus(user.getStatus());
                existing.setCode(user.getCode());
                existing.setRole(user.getRole());
                existing.setSeller(user.getSeller());
                if (user.getPassword() != null && !user.getPassword().isBlank()) {
                    existing.setPassword(user.getPassword());
                }
                userService.save(existing);
                redirectAttributes.addFlashAttribute("success", "Cập nhật người dùng thành công!");
                return "redirect:/admin/users";
            }
        }
        userService.save(user);
        redirectAttributes.addFlashAttribute("success", "Thêm người dùng mới thành công!");
        return "redirect:/admin/users";
    }

    @GetMapping("/delete/{id}")
    public String deleteUser(@PathVariable Integer id, RedirectAttributes redirectAttributes) {
        try {
            userService.deleteById(id);
            redirectAttributes.addFlashAttribute("success", "Đã xóa người dùng #" + id + " thành công!");
        } catch (DataIntegrityViolationException ex) {
            redirectAttributes.addFlashAttribute("error",
                    "Không thể xóa người dùng #" + id + " vì đang được dữ liệu khác (Giỏ hàng / Hóa đơn) tham chiếu!");
        } catch (Exception ex) {
            redirectAttributes.addFlashAttribute("error", "Lỗi khi xóa người dùng: " + ex.getMessage());
        }
        return "redirect:/admin/users";
    }
}
