package com.uteshop.repository;

import com.uteshop.entity.Category_24110061;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface CategoryRepository_24110061 extends JpaRepository<Category_24110061, Integer> {

    Page<Category_24110061> findByCategoryNameContainingIgnoreCase(String categoryName, Pageable pageable);
}
