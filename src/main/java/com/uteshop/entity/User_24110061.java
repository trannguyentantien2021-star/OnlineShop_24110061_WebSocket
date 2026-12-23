package com.uteshop.entity;

import jakarta.persistence.*;

@Entity
@Table(name = "Users")
public class User_24110061 {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "userId")
    private Integer userId;

    @Column(name = "username", columnDefinition = "NVARCHAR(50)")
    private String username;

    @Column(name = "email", columnDefinition = "NVARCHAR(100)")
    private String email;

    @Column(name = "fullname", columnDefinition = "NVARCHAR(50)")
    private String fullname;

    @Column(name = "password", columnDefinition = "NVARCHAR(50)")
    private String password;

    @Column(name = "images", columnDefinition = "NVARCHAR(500)")
    private String images;

    @Column(name = "phone", columnDefinition = "NVARCHAR(20)")
    private String phone;

    @Column(name = "status")
    private Integer status = 1;

    @Column(name = "code", columnDefinition = "NVARCHAR(50)")
    private String code;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "roleId")
    private UserRole_24110061 role;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "sellerId")
    private Seller_24110061 seller;

    public User_24110061() {
    }

    public Integer getUserId() {
        return userId;
    }

    public void setUserId(Integer userId) {
        this.userId = userId;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getFullname() {
        return fullname;
    }

    public void setFullname(String fullname) {
        this.fullname = fullname;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getImages() {
        return images;
    }

    public void setImages(String images) {
        this.images = images;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public Integer getStatus() {
        return status;
    }

    public void setStatus(Integer status) {
        this.status = status;
    }

    public String getCode() {
        return code;
    }

    public void setCode(String code) {
        this.code = code;
    }

    public UserRole_24110061 getRole() {
        return role;
    }

    public void setRole(UserRole_24110061 role) {
        this.role = role;
    }

    public Seller_24110061 getSeller() {
        return seller;
    }

    public void setSeller(Seller_24110061 seller) {
        this.seller = seller;
    }
}
