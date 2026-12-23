package com.uteshop.config;

import com.uteshop.entity.*;
import com.uteshop.repository.*;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

import java.time.LocalDate;

@Component
public class DataInitializer_24110061 implements CommandLineRunner {

    private final UserRoleRepository_24110061 roleRepository;
    private final SellerRepository_24110061 sellerRepository;
    private final UserRepository_24110061 userRepository;
    private final CategoryRepository_24110061 categoryRepository;
    private final ProductRepository_24110061 productRepository;

    public DataInitializer_24110061(UserRoleRepository_24110061 roleRepository,
                                      SellerRepository_24110061 sellerRepository,
                                      UserRepository_24110061 userRepository,
                                      CategoryRepository_24110061 categoryRepository,
                                      ProductRepository_24110061 productRepository) {
        this.roleRepository = roleRepository;
        this.sellerRepository = sellerRepository;
        this.userRepository = userRepository;
        this.categoryRepository = categoryRepository;
        this.productRepository = productRepository;
    }

    @Override
    public void run(String... args) {
        if (roleRepository.count() > 0) {
            return;
        }

        // 1. UserRoles
        UserRole_24110061 roleAdmin = createRole("ADMIN");
        UserRole_24110061 roleSeller = createRole("SELLER");
        UserRole_24110061 roleUser = createRole("USER");

        // 2. Sellers (3 cua hang de nhom theo SellerID o Cau 3)
        Seller_24110061 seller1 = createSeller("Cửa hàng Sách Công Nghệ UTE", "/images/products/book1.svg");
        Seller_24110061 seller2 = createSeller("Nhà Sách Sinh Viên Thủ Đức", "/images/products/book2.svg");
        Seller_24110061 seller3 = createSeller("Thế Giới Giáo Trình IT", "/images/products/book3.svg");

        // 3. Users (8 tai khoan -> du 2 trang phan trang voi size=5)
        createUser("admin", "admin@uteshop.vn", "Admin Trần Nguyễn Tân Tiến", "123456", "0901111111", roleAdmin, null);
        createUser("seller1", "seller1@uteshop.vn", "Chủ Shop UTE Tech", "123456", "0902222222", roleSeller, seller1);
        createUser("24110061", "24110061@student.hcmute.edu.vn", "Trần Nguyễn Tân Tiến", "123456", "0903333333", roleUser, null);
        createUser("sinhvien02", "sv02@student.hcmute.edu.vn", "Nguyễn Văn An", "123456", "0904444444", roleUser, null);
        createUser("sinhvien03", "sv03@student.hcmute.edu.vn", "Lê Thị Bình", "123456", "0905555555", roleUser, null);
        createUser("sinhvien04", "sv04@student.hcmute.edu.vn", "Phạm Hoàng Cường", "123456", "0906666666", roleUser, null);
        createUser("seller2", "seller2@uteshop.vn", "Chủ Shop Thủ Đức", "123456", "0907777777", roleSeller, seller2);
        createUser("sinhvien05", "sv05@student.hcmute.edu.vn", "Võ Minh Đức", "123456", "0908888888", roleUser, null);

        // 4. Categories (8 danh muc -> du 2 trang phan trang voi size=5)
        Category_24110061 catJava = createCategory("Lập trình Java & Spring Boot", "/images/products/book1.svg");
        Category_24110061 catSql = createCategory("Cơ sở dữ liệu SQL Server", "/images/products/book2.svg");
        Category_24110061 catWeb = createCategory("Thiết kế Giao diện Web", "/images/products/book3.svg");
        Category_24110061 catAi = createCategory("Trí tuệ Nhân tạo & Data", "/images/products/book4.svg");
        Category_24110061 catNet = createCategory("Mạng máy tính & Bảo mật", "/images/products/book1.svg");
        Category_24110061 catSoft = createCategory("Kỹ năng mềm & Ngoại ngữ", "/images/products/book2.svg");
        Category_24110061 catAlgo = createCategory("Cấu trúc dữ liệu & Giải thuật", "/images/products/book3.svg");
        Category_24110061 catDoc = createCategory("Đồ án & Tài liệu tham khảo", "/images/products/book4.svg");

        // 5. Products (nhom theo 3 Seller)
        createProduct("Giáo trình Spring Boot 3 & JPA Thực Chiến", 8930001001L, catJava, seller1,
                "Hướng dẫn xây dựng ứng dụng Web doanh nghiệp với Spring Boot 3, Spring Data JPA, JSP/JSTL và SiteMesh 3 theo mô hình 3 tầng.",
                185000.0, 45, 45, "/images/products/book1.svg");
        createProduct("Làm chủ SQL Server & Tối ưu Truy vấn", 8930001002L, catSql, seller1,
                "Sách chuyên sâu về thiết kế CSDL quan hệ, Stored Procedure, Trigger, Index và tối ưu hiệu năng SQL Server.",
                145000.0, 30, 30, "/images/products/book2.svg");
        createProduct("Lập trình Web JSP, Servlet & Bootstrap 5", 8930001003L, catWeb, seller1,
                "Tài liệu nền tảng cho sinh viên CNTT xây dựng website chuẩn MVC, Session, Interceptor và giao diện responsive.",
                120000.0, 60, 60, "/images/products/book3.svg");

        createProduct("Cấu trúc Dữ liệu & Giải thuật với Java", 8930002001L, catAlgo, seller2,
                "Phân tích độ phức tạp thuật toán, cây tìm kiếm nhị phân, đồ thị và quy hoạch động kèm mã nguồn minh họa.",
                160000.0, 25, 25, "/images/products/book4.svg");
        createProduct("Nhập môn Trí tuệ Nhân tạo & Machine Learning", 8930002002L, catAi, seller2,
                "Cung cấp kiến thức cơ bản về học có giám sát, học không giám sát, mạng nơ-ron và ứng dụng thực tế.",
                210000.0, 20, 20, "/images/products/book1.svg");

        createProduct("An toàn Thông tin & Bảo mật Ứng dụng Web", 8930003001L, catNet, seller3,
                "Phòng chống SQL Injection, XSS, CSRF và bảo mật phiên đăng nhập cho các hệ thống web hiện đại.",
                175000.0, 35, 35, "/images/products/book2.svg");
        createProduct("Tiếng Anh Chuyên ngành Công nghệ Thông tin", 8930003002L, catSoft, seller3,
                "Tổng hợp từ vựng, thuật ngữ và kỹ năng đọc hiểu tài liệu kỹ thuật phần mềm dành cho sinh viên.",
                95000.0, 80, 80, "/images/products/book3.svg");
        createProduct("Hướng dẫn Đồ án Môn Lập trình Web", 8930003003L, catDoc, seller3,
                "Tổng hợp mẫu phân tích thiết kế hệ thống, sơ đồ ERD và quy trình triển khai ứng dụng thương mại điện tử.",
                110000.0, 50, 50, "/images/products/book4.svg");
    }

    private UserRole_24110061 createRole(String name) {
        UserRole_24110061 r = new UserRole_24110061();
        r.setRoleName(name);
        return roleRepository.save(r);
    }

    private Seller_24110061 createSeller(String name, String img) {
        Seller_24110061 s = new Seller_24110061();
        s.setSellername(name);
        s.setImages(img);
        s.setStatus(1);
        return sellerRepository.save(s);
    }

    private User_24110061 createUser(String username, String email, String fullname, String pass,
                                     String phone, UserRole_24110061 role, Seller_24110061 seller) {
        User_24110061 u = new User_24110061();
        u.setUsername(username);
        u.setEmail(email);
        u.setFullname(fullname);
        u.setPassword(pass);
        u.setPhone(phone);
        u.setStatus(1);
        u.setCode("UTE_" + username.toUpperCase());
        u.setRole(role);
        u.setSeller(seller);
        return userRepository.save(u);
    }

    private Category_24110061 createCategory(String name, String img) {
        Category_24110061 c = new Category_24110061();
        c.setCategoryName(name);
        c.setImages(img);
        c.setStatus(1);
        return categoryRepository.save(c);
    }

    private Product_24110061 createProduct(String name, Long code, Category_24110061 cat, Seller_24110061 seller,
                                           String desc, Double price, Integer amount, Integer stock, String img) {
        Product_24110061 p = new Product_24110061();
        p.setProductName(name);
        p.setProductCode(code);
        p.setCategory(cat);
        p.setSeller(seller);
        p.setDescription(desc);
        p.setPrice(price);
        p.setAmount(amount);
        p.setStock(stock);
        p.setImages(img);
        p.setWishlist(0);
        p.setStatus(1);
        p.setCreateDate(LocalDate.now());
        return productRepository.save(p);
    }
}
