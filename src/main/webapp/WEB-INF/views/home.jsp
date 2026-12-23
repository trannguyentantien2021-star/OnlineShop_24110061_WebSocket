<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head>
    <title>Trang Chủ</title>
</head>
<body>
<div class="p-5 mb-4 bg-white rounded-4 shadow-sm border">
    <div class="row align-items-center">
        <div class="col-lg-8">
            <c:choose>
                <c:when test="${not empty sessionScope.currentUser}">
                    <span class="badge bg-primary-subtle text-primary mb-2">Trang chủ của User (${sessionScope.currentUser.role.roleName})</span>
                    <h2 class="fw-bold mb-2">Xin chào, ${sessionScope.currentUser.fullname}!</h2>
                </c:when>
                <c:otherwise>
                    <span class="badge bg-secondary-subtle text-dark mb-2">Chào mừng khách ghé thăm</span>
                    <h2 class="fw-bold mb-2">UTE Online Shop – Hệ thống Thương mại Điện tử</h2>
                </c:otherwise>
            </c:choose>
            <p class="text-muted mb-4">
                Website bán sách &amp; giáo trình công nghệ thông tin. Khám phá danh sách sản phẩm theo từng cửa hàng (Seller) hoặc đăng nhập để sử dụng các chức năng phân quyền.
            </p>
            <div class="d-flex flex-wrap gap-2">
                <a href="${pageContext.request.contextPath}/products" class="btn btn-primary">
                    <i class="bi bi-box-seam me-1"></i>Xem Sản phẩm theo Cửa hàng
                </a>
                <c:if test="${empty sessionScope.currentUser}">
                    <a href="${pageContext.request.contextPath}/login" class="btn btn-outline-primary">
                        <i class="bi bi-box-arrow-in-right me-1"></i>Đăng nhập
                    </a>
                </c:if>
                <c:if test="${not empty sessionScope.currentUser and sessionScope.currentUser.role.roleName == 'ADMIN'}">
                    <a href="${pageContext.request.contextPath}/admin" class="btn btn-warning">
                        <i class="bi bi-shield-lock me-1"></i>Vào Trang quản trị
                    </a>
                </c:if>
            </div>
        </div>
        <div class="col-lg-4 text-center mt-4 mt-lg-0">
            <i class="bi bi-shop text-primary display-1"></i>
        </div>
    </div>
</div>
</body>
</html>
