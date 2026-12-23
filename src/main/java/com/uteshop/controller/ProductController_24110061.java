package com.uteshop.controller;

import com.uteshop.entity.Product_24110061;
import com.uteshop.service.ProductService_24110061;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.Optional;

@Controller
@RequestMapping("/products")
public class ProductController_24110061 {

    private final ProductService_24110061 productService;

    public ProductController_24110061(ProductService_24110061 productService) {
        this.productService = productService;
    }

    @GetMapping
    public String listProductsGroupedBySeller(Model model) {
        model.addAttribute("sellerProductsMap", productService.getProductsGroupedBySeller());
        return "product/list";
    }

    @GetMapping("/detail/{id}")
    public String viewProductDetail(@PathVariable Integer id,
                                    RedirectAttributes redirectAttributes,
                                    Model model) {
        Optional<Product_24110061> productOpt = productService.findById(id);
        if (productOpt.isEmpty()) {
            redirectAttributes.addFlashAttribute("error", "Không tìm thấy sản phẩm!");
            return "redirect:/products";
        }
        model.addAttribute("product", productOpt.get());
        return "product/detail";
    }
}
