package com.uteshop.entity;

import jakarta.persistence.*;
import java.util.List;

@Entity
@Table(name = "Category")
public class Category_24110061 {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "categoryId")
    private Integer categoryId;

    @Column(name = "categoryName", columnDefinition = "NVARCHAR(200)")
    private String categoryName;

    @Column(name = "images", columnDefinition = "NVARCHAR(500)")
    private String images;

    @Column(name = "status")
    private Integer status = 1;

    @OneToMany(mappedBy = "category", fetch = FetchType.LAZY)
    private List<Product_24110061> products;

    public Category_24110061() {
    }

    public Integer getCategoryId() {
        return categoryId;
    }

    public void setCategoryId(Integer categoryId) {
        this.categoryId = categoryId;
    }

    public String getCategoryName() {
        return categoryName;
    }

    public void setCategoryName(String categoryName) {
        this.categoryName = categoryName;
    }

    public String getImages() {
        return images;
    }

    public void setImages(String images) {
        this.images = images;
    }

    public Integer getStatus() {
        return status;
    }

    public void setStatus(Integer status) {
        this.status = status;
    }

    public List<Product_24110061> getProducts() {
        return products;
    }

    public void setProducts(List<Product_24110061> products) {
        this.products = products;
    }
}
