package com.uteshop.controller;

import com.uteshop.entity.User_24110061;
import com.uteshop.service.CategoryService_24110061;
import com.uteshop.service.ProductService_24110061;
import com.uteshop.service.UserService_24110061;
import jakarta.servlet.http.HttpSession;
import org.springframework.data.domain.PageRequest;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class HomeController_24110061 {

    private final ProductService_24110061 productService;
    private final UserService_24110061 userService;
    private final CategoryService_24110061 categoryService;

    public HomeController_24110061(ProductService_24110061 productService,
                                   UserService_24110061 userService,
                                   CategoryService_24110061 categoryService) {
        this.productService = productService;
        this.userService = userService;
        this.categoryService = categoryService;
    }

    @GetMapping({"/", "/home"})
    public String home(@RequestParam(required = false) String error, Model model) {
        if ("forbidden".equals(error)) {
            model.addAttribute("error", "Bạn không có quyền truy cập Trang quản trị (chỉ dành cho Admin)!");
        }
        return "home";
    }

    @GetMapping("/seller/home")
    public String sellerHome(HttpSession session, Model model) {
        User_24110061 currentUser = (User_24110061) session.getAttribute("currentUser");
        if (currentUser == null) {
            return "redirect:/login?error=required";
        }
        if (currentUser.getSeller() != null) {
            model.addAttribute("seller", currentUser.getSeller());
            model.addAttribute("sellerProducts", productService.findBySellerId(currentUser.getSeller().getSellerId()));
        }
        return "seller/home";
    }

    @GetMapping("/admin")
    public String adminHome(Model model) {
        model.addAttribute("totalUsers", userService.findAll(null, PageRequest.of(0, 1)).getTotalElements());
        model.addAttribute("totalCategories", categoryService.findAll(null, PageRequest.of(0, 1)).getTotalElements());
        return "admin/dashboard";
    }
}
