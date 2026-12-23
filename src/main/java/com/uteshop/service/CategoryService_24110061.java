package com.uteshop.service;

import com.uteshop.entity.Category_24110061;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

import java.util.List;
import java.util.Optional;

public interface CategoryService_24110061 {

    Page<Category_24110061> findAll(String keyword, Pageable pageable);

    List<Category_24110061> findAllList();

    Optional<Category_24110061> findById(Integer categoryId);

    Category_24110061 save(Category_24110061 category);

    void deleteById(Integer categoryId);
}
