package com.uteshop.controller;

import com.uteshop.entity.Category_24110061;
import com.uteshop.service.CategoryService_24110061;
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
@RequestMapping("/admin/categories")
public class AdminCategoryController_24110061 {

    private final CategoryService_24110061 categoryService;

    public AdminCategoryController_24110061(CategoryService_24110061 categoryService) {
        this.categoryService = categoryService;
    }

    @GetMapping
    public String listCategories(@RequestParam(required = false, defaultValue = "") String keyword,
                                 @RequestParam(defaultValue = "0") int page,
                                 @RequestParam(defaultValue = "5") int size,
                                 Model model) {
        Page<Category_24110061> categoryPage = categoryService.findAll(
                keyword, PageRequest.of(Math.max(page, 0), size, Sort.by("categoryId").ascending()));
        model.addAttribute("categoryPage", categoryPage);
        model.addAttribute("keyword", keyword);
        model.addAttribute("currentPage", page);
        return "admin/category/list";
    }

    @GetMapping("/detail/{id}")
    public String viewCategory(@PathVariable Integer id, RedirectAttributes redirectAttributes, Model model) {
        Optional<Category_24110061> catOpt = categoryService.findById(id);
        if (catOpt.isEmpty()) {
            redirectAttributes.addFlashAttribute("error", "Không tìm thấy danh mục!");
            return "redirect:/admin/categories";
        }
        model.addAttribute("category", catOpt.get());
        return "admin/category/detail";
    }

    @GetMapping("/create")
    public String showCreateForm(Model model) {
        Category_24110061 cat = new Category_24110061();
        cat.setStatus(1);
        model.addAttribute("category", cat);
        model.addAttribute("pageTitle", "Thêm Danh mục mới");
        return "admin/category/form";
    }

    @GetMapping("/edit/{id}")
    public String showEditForm(@PathVariable Integer id, RedirectAttributes redirectAttributes, Model model) {
        Optional<Category_24110061> catOpt = categoryService.findById(id);
        if (catOpt.isEmpty()) {
            redirectAttributes.addFlashAttribute("error", "Không tìm thấy danh mục!");
            return "redirect:/admin/categories";
        }
        model.addAttribute("category", catOpt.get());
        model.addAttribute("pageTitle", "Cập nhật Danh mục");
        return "admin/category/form";
    }

    @PostMapping("/save")
    public String saveCategory(@ModelAttribute Category_24110061 category, RedirectAttributes redirectAttributes) {
        if (category.getStatus() == null) {
            category.setStatus(1);
        }
        categoryService.save(category);
        redirectAttributes.addFlashAttribute("success",
                category.getCategoryId() != null ? "Lưu danh mục thành công!" : "Thêm danh mục thành công!");
        return "redirect:/admin/categories";
    }

    @GetMapping("/delete/{id}")
    public String deleteCategory(@PathVariable Integer id, RedirectAttributes redirectAttributes) {
        try {
            categoryService.deleteById(id);
            redirectAttributes.addFlashAttribute("success", "Đã xóa danh mục #" + id + " thành công!");
        } catch (DataIntegrityViolationException ex) {
            redirectAttributes.addFlashAttribute("error",
                    "Không thể xóa danh mục #" + id + " vì đang có sản phẩm (Product) tham chiếu đến danh mục này!");
        } catch (Exception ex) {
            redirectAttributes.addFlashAttribute("error", "Lỗi khi xóa danh mục: " + ex.getMessage());
        }
        return "redirect:/admin/categories";
    }
}
