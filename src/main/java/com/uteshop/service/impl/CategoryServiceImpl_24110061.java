package com.uteshop.service.impl;

import com.uteshop.entity.Category_24110061;
import com.uteshop.repository.CategoryRepository_24110061;
import com.uteshop.service.CategoryService_24110061;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

@Service
@Transactional
public class CategoryServiceImpl_24110061 implements CategoryService_24110061 {

    private final CategoryRepository_24110061 categoryRepository;

    public CategoryServiceImpl_24110061(CategoryRepository_24110061 categoryRepository) {
        this.categoryRepository = categoryRepository;
    }

    @Override
    @Transactional(readOnly = true)
    public Page<Category_24110061> findAll(String keyword, Pageable pageable) {
        if (keyword != null && !keyword.trim().isEmpty()) {
            return categoryRepository.findByCategoryNameContainingIgnoreCase(keyword.trim(), pageable);
        }
        return categoryRepository.findAll(pageable);
    }

    @Override
    @Transactional(readOnly = true)
    public List<Category_24110061> findAllList() {
        return categoryRepository.findAll();
    }

    @Override
    @Transactional(readOnly = true)
    public Optional<Category_24110061> findById(Integer categoryId) {
        return categoryRepository.findById(categoryId);
    }

    @Override
    public Category_24110061 save(Category_24110061 category) {
        return categoryRepository.save(category);
    }

    @Override
    public void deleteById(Integer categoryId) {
        categoryRepository.deleteById(categoryId);
    }
}
