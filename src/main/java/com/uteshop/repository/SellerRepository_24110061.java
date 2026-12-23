package com.uteshop.repository;

import com.uteshop.entity.Seller_24110061;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface SellerRepository_24110061 extends JpaRepository<Seller_24110061, Integer> {
    List<Seller_24110061> findAllByOrderBySellerIdAsc();
}
