package com.uteshop.entity;

import jakarta.persistence.*;
import java.util.List;

@Entity
@Table(name = "Seller")
public class Seller_24110061 {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "sellerId")
    private Integer sellerId;

    @Column(name = "sellername", columnDefinition = "NVARCHAR(50)")
    private String sellername;

    @Column(name = "images", columnDefinition = "NVARCHAR(500)")
    private String images;

    @Column(name = "status")
    private Integer status = 1;

    @OneToMany(mappedBy = "seller", fetch = FetchType.LAZY)
    private List<Product_24110061> products;

    @OneToMany(mappedBy = "seller", fetch = FetchType.LAZY)
    private List<User_24110061> users;

    public Seller_24110061() {
    }

    public Integer getSellerId() {
        return sellerId;
    }

    public void setSellerId(Integer sellerId) {
        this.sellerId = sellerId;
    }

    public String getSellername() {
        return sellername;
    }

    public void setSellername(String sellername) {
        this.sellername = sellername;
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

    public List<User_24110061> getUsers() {
        return users;
    }

    public void setUsers(List<User_24110061> users) {
        this.users = users;
    }
}
