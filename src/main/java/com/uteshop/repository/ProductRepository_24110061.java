package com.uteshop.repository;

import com.uteshop.entity.Product_24110061;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface ProductRepository_24110061 extends JpaRepository<Product_24110061, Integer> {

    List<Product_24110061> findBySellerSellerIdOrderByProductIdAsc(Integer sellerId);

    List<Product_24110061> findAllByOrderBySellerSellerIdAscProductIdAsc();
}
