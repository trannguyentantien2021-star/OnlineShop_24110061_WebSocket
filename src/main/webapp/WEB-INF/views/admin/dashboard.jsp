<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<html>
<head>
    <title>Trang Quản Trị</title>
</head>
<body>
<h3 class="fw-bold mb-3"><i class="bi bi-shield-lock me-2 text-primary"></i>Trang Quản Trị Hệ Thống (Admin)</h3>
<p class="text-muted">Chào mừng <strong>${sessionScope.currentUser.fullname}</strong>. Chỉ tài khoản có vai trò ADMIN mới truy cập được khu vực này.</p>

<div class="row g-4 mt-2">
    <div class="col-md-6">
        <div class="card shadow-sm border-0 rounded-4 h-100">
            <div class="card-body">
                <h5 class="fw-bold text-success"><i class="bi bi-people me-2"></i>Quản lý Người dùng (Users)</h5>
                <p class="text-muted mb-2">Tổng số tài khoản hiện có: <strong>${totalUsers}</strong></p>
                <a href="${pageContext.request.contextPath}/admin/users" class="btn btn-success">
                    <i class="bi bi-arrow-right-circle me-1"></i>Đi tới Quản lý Users
                </a>
            </div>
        </div>
    </div>
    <div class="col-md-6">
        <div class="card shadow-sm border-0 rounded-4 h-100">
            <div class="card-body">
                <h5 class="fw-bold text-warning"><i class="bi bi-tags me-2"></i>Quản lý Danh mục (Category)</h5>
                <p class="text-muted mb-2">Tổng số danh mục hiện có: <strong>${totalCategories}</strong></p>
                <a href="${pageContext.request.contextPath}/admin/categories" class="btn btn-warning">
                    <i class="bi bi-arrow-right-circle me-1"></i>Đi tới Quản lý Category
                </a>
            </div>
        </div>
    </div>
</div>
</body>
</html>
