<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<header>
    <nav class="navbar navbar-expand-lg navbar-dark bg-primary shadow-sm">
        <div class="container">
            <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/home">
                <i class="bi bi-shop me-2"></i>UTE Online Shop
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#mainNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="mainNav">
                <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/home">
                            <i class="bi bi-house-door me-1"></i>Trang Chủ
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/products">
                            <i class="bi bi-box-seam me-1"></i>Sản phẩm
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/chat">
                            <i class="bi bi-chat-dots me-1"></i>Hỗ trợ trực tuyến
                        </a>
                    </li>
                    <c:if test="${not empty sessionScope.currentUser and sessionScope.currentUser.role != null and sessionScope.currentUser.role.roleName == 'ADMIN'}">
                        <li class="nav-item">
                            <a class="nav-link text-warning fw-semibold" href="${pageContext.request.contextPath}/admin">
                                <i class="bi bi-shield-lock me-1"></i>Trang quản trị
                            </a>
                        </li>
                    </c:if>
                    <c:if test="${not empty sessionScope.currentUser and sessionScope.currentUser.role != null and sessionScope.currentUser.role.roleName == 'SELLER'}">
                        <li class="nav-item">
                            <a class="nav-link text-info fw-semibold" href="${pageContext.request.contextPath}/seller/home">
                                <i class="bi bi-shop-window me-1"></i>Kênh Người Bán
                            </a>
                        </li>
                    </c:if>
                </ul>

                <ul class="navbar-nav ms-auto mb-2 mb-lg-0">
                    <c:choose>
                        <c:when test="${not empty sessionScope.currentUser}">
                            <li class="nav-item">
                                <span class="nav-link text-white">
                                    <i class="bi bi-person-circle me-1"></i>
                                    ${sessionScope.currentUser.fullname} (${sessionScope.currentUser.role.roleName})
                                </span>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link text-warning fw-semibold" href="${pageContext.request.contextPath}/logout">
                                    <i class="bi bi-box-arrow-right me-1"></i>Đăng xuất
                                </a>
                            </li>
                        </c:when>
                        <c:otherwise>
                            <li class="nav-item">
                                <a class="nav-link" href="${pageContext.request.contextPath}/login">
                                    <i class="bi bi-box-arrow-in-right me-1"></i>Đăng nhập
                                </a>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link" href="${pageContext.request.contextPath}/register">
                                    <i class="bi bi-person-plus me-1"></i>Đăng ký
                                </a>
                            </li>
                        </c:otherwise>
                    </c:choose>
                </ul>
            </div>
        </div>
    </nav>
</header>
