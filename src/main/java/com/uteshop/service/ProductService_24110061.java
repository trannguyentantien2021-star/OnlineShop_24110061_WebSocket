package com.uteshop.service;

import com.uteshop.entity.Product_24110061;
import com.uteshop.entity.Seller_24110061;

import java.util.List;
import java.util.Map;
import java.util.Optional;

public interface ProductService_24110061 {

    Map<Seller_24110061, List<Product_24110061>> getProductsGroupedBySeller();

    List<Product_24110061> findBySellerId(Integer sellerId);

    Optional<Product_24110061> findById(Integer productId);

    Product_24110061 save(Product_24110061 product);
}
