package com.uteshop.service.impl;

import com.uteshop.entity.Product_24110061;
import com.uteshop.entity.Seller_24110061;
import com.uteshop.repository.ProductRepository_24110061;
import com.uteshop.repository.SellerRepository_24110061;
import com.uteshop.service.ProductService_24110061;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;

@Service
@Transactional
public class ProductServiceImpl_24110061 implements ProductService_24110061 {

    private final ProductRepository_24110061 productRepository;
    private final SellerRepository_24110061 sellerRepository;

    public ProductServiceImpl_24110061(ProductRepository_24110061 productRepository,
                                       SellerRepository_24110061 sellerRepository) {
        this.productRepository = productRepository;
        this.sellerRepository = sellerRepository;
    }

    @Override
    @Transactional(readOnly = true)
    public Map<Seller_24110061, List<Product_24110061>> getProductsGroupedBySeller() {
        Map<Seller_24110061, List<Product_24110061>> grouped = new LinkedHashMap<>();
        List<Seller_24110061> sellers = sellerRepository.findAllByOrderBySellerIdAsc();
        for (Seller_24110061 seller : sellers) {
            List<Product_24110061> products = productRepository.findBySellerSellerIdOrderByProductIdAsc(seller.getSellerId());
            if (!products.isEmpty()) {
                grouped.put(seller, products);
            }
        }
        return grouped;
    }

    @Override
    @Transactional(readOnly = true)
    public List<Product_24110061> findBySellerId(Integer sellerId) {
        return productRepository.findBySellerSellerIdOrderByProductIdAsc(sellerId);
    }

    @Override
    @Transactional(readOnly = true)
    public Optional<Product_24110061> findById(Integer productId) {
        return productRepository.findById(productId);
    }

    @Override
    public Product_24110061 save(Product_24110061 product) {
        return productRepository.save(product);
    }
}
