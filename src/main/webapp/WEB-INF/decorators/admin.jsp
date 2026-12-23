<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><sitemesh:write property="title"/> - Trang Quản Trị Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/style.css" rel="stylesheet">
    <sitemesh:write property="head"/>
</head>
<body>
    <jsp:include page="/WEB-INF/common/header.jsp"/>

    <div class="main-content container-fluid py-4">
        <div class="row">
            <aside class="col-md-3 col-lg-2 mb-4">
                <div class="list-group shadow-sm">
                    <div class="list-group-item bg-dark text-white fw-bold">
                        <i class="bi bi-shield-lock me-2"></i>ADMIN PANEL
                    </div>
                    <a href="${pageContext.request.contextPath}/admin" class="list-group-item list-group-item-action">
                        <i class="bi bi-speedometer2 me-2 text-primary"></i>Tổng quan Admin
                    </a>
                    <a href="${pageContext.request.contextPath}/admin/users" class="list-group-item list-group-item-action">
                        <i class="bi bi-people me-2 text-success"></i>Quản lý Users
                    </a>
                    <a href="${pageContext.request.contextPath}/admin/categories" class="list-group-item list-group-item-action">
                        <i class="bi bi-tags me-2 text-warning"></i>Quản lý Category
                    </a>
                    <a href="${pageContext.request.contextPath}/admin/chat" class="list-group-item list-group-item-action">
                        <i class="bi bi-headset me-2 text-danger"></i>Hỗ trợ Khách hàng (Chat)
                    </a>
                    <a href="${pageContext.request.contextPath}/products" class="list-group-item list-group-item-action">
                        <i class="bi bi-box-seam me-2 text-info"></i>Xem Sản phẩm
                    </a>
                </div>
            </aside>

            <main class="col-md-9 col-lg-10">
                <c:if test="${not empty success}">
                    <div class="alert alert-success alert-dismissible fade show" role="alert">
                        <i class="bi bi-check-circle-fill me-2"></i>${success}
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                </c:if>
                <c:if test="${not empty error}">
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        <i class="bi bi-exclamation-triangle-fill me-2"></i>${error}
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                </c:if>

                <sitemesh:write property="body"/>
            </main>
        </div>
    </div>

    <jsp:include page="/WEB-INF/common/footer.jsp"/>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
