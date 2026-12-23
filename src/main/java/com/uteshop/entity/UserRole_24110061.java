package com.uteshop.entity;

import jakarta.persistence.*;
import java.util.List;

@Entity
@Table(name = "UserRoles")
public class UserRole_24110061 {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "roleId")
    private Integer roleId;

    @Column(name = "roleName", columnDefinition = "NVARCHAR(50)")
    private String roleName;

    @OneToMany(mappedBy = "role", fetch = FetchType.LAZY)
    private List<User_24110061> users;

    public UserRole_24110061() {
    }

    public Integer getRoleId() {
        return roleId;
    }

    public void setRoleId(Integer roleId) {
        this.roleId = roleId;
    }

    public String getRoleName() {
        return roleName;
    }

    public void setRoleName(String roleName) {
        this.roleName = roleName;
    }

    public List<User_24110061> getUsers() {
        return users;
    }

    public void setUsers(List<User_24110061> users) {
        this.users = users;
    }
}
