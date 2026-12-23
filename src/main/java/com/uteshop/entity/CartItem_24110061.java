package com.uteshop.entity;

import jakarta.persistence.*;

@Entity
@Table(name = "CartItem")
public class CartItem_24110061 {

    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    @Column(name = "cartItemId", columnDefinition = "NVARCHAR(50)")
    private String cartItemId;

    @Column(name = "quantity")
    private Integer quantity;

    @Column(name = "unitPrice")
    private Double unitPrice;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "productId")
    private Product_24110061 product;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "cartId")
    private Cart_24110061 cart;

    public CartItem_24110061() {
    }

    public String getCartItemId() {
        return cartItemId;
    }

    public void setCartItemId(String cartItemId) {
        this.cartItemId = cartItemId;
    }

    public Integer getQuantity() {
        return quantity;
    }

    public void setQuantity(Integer quantity) {
        this.quantity = quantity;
    }

    public Double getUnitPrice() {
        return unitPrice;
    }

    public void setUnitPrice(Double unitPrice) {
        this.unitPrice = unitPrice;
    }

    public Product_24110061 getProduct() {
        return product;
    }

    public void setProduct(Product_24110061 product) {
        this.product = product;
    }

    public Cart_24110061 getCart() {
        return cart;
    }

    public void setCart(Cart_24110061 cart) {
        this.cart = cart;
    }
}
