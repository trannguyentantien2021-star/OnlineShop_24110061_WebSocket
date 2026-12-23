<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<html>
<head>
    <title>Chi tiết Category #${category.categoryId}</title>
</head>
<body>
<div class="card shadow-sm border-0 rounded-4" style="max-width: 600px;">
    <div class="card-header bg-white py-3 d-flex justify-content-between align-items-center">
        <h4 class="mb-0 fw-bold">Chi tiết Danh mục #${category.categoryId}</h4>
        <a href="${pageContext.request.contextPath}/admin/categories" class="btn btn-sm btn-outline-secondary">Quay lại</a>
    </div>
    <div class="card-body">
        <table class="table table-bordered mb-0">
            <tr><th style="width: 35%;">Category ID</th><td>${category.categoryId}</td></tr>
            <tr><th>Tên danh mục</th><td>${category.categoryName}</td></tr>
            <tr><th>Hình ảnh</th><td>${category.images}</td></tr>
            <tr><th>Trạng thái</th><td>${category.status == 1 ? 'Hiển thị' : 'Ẩn'}</td></tr>
        </table>
    </div>
</div>
</body>
</html>
