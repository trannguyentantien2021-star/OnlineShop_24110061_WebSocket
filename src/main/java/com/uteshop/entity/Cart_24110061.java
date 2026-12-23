package com.uteshop.entity;

import jakarta.persistence.*;
import java.time.LocalDateTime;
import java.util.List;

@Entity
@Table(name = "Cart")
public class Cart_24110061 {

    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    @Column(name = "cartId", columnDefinition = "NVARCHAR(50)")
    private String cartId;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "userId")
    private User_24110061 user;

    @Column(name = "buyDate")
    private LocalDateTime buyDate = LocalDateTime.now();

    @Column(name = "status")
    private Integer status = 1;

    @OneToMany(mappedBy = "cart", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
    private List<CartItem_24110061> items;

    public Cart_24110061() {
    }

    public String getCartId() {
        return cartId;
    }

    public void setCartId(String cartId) {
        this.cartId = cartId;
    }

    public User_24110061 getUser() {
        return user;
    }

    public void setUser(User_24110061 user) {
        this.user = user;
    }

    public LocalDateTime getBuyDate() {
        return buyDate;
    }

    public void setBuyDate(LocalDateTime buyDate) {
        this.buyDate = buyDate;
    }

    public Integer getStatus() {
        return status;
    }

    public void setStatus(Integer status) {
        this.status = status;
    }

    public List<CartItem_24110061> getItems() {
        return items;
    }

    public void setItems(List<CartItem_24110061> items) {
        this.items = items;
    }
}
