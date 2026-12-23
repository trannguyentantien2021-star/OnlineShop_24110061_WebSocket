<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<html>
<head>
    <title>Chi tiết User #${user.userId}</title>
</head>
<body>
<div class="card shadow-sm border-0 rounded-4" style="max-width: 650px;">
    <div class="card-header bg-white py-3 d-flex justify-content-between align-items-center">
        <h4 class="mb-0 fw-bold">Chi tiết Người dùng #${user.userId}</h4>
        <a href="${pageContext.request.contextPath}/admin/users" class="btn btn-sm btn-outline-secondary">Quay lại</a>
    </div>
    <div class="card-body">
        <table class="table table-bordered mb-0">
            <tr><th style="width: 35%;">User ID</th><td>${user.userId}</td></tr>
            <tr><th>Username</th><td>${user.username}</td></tr>
            <tr><th>Họ và tên</th><td>${user.fullname}</td></tr>
            <tr><th>Email</th><td>${user.email}</td></tr>
            <tr><th>Điện thoại</th><td>${user.phone}</td></tr>
            <tr><th>Vai trò (Role)</th><td>${user.role != null ? user.role.roleName : 'N/A'}</td></tr>
            <tr><th>Cửa hàng (Seller)</th><td>${user.seller != null ? user.seller.sellername : 'Không'}</td></tr>
            <tr><th>Trạng thái</th><td>${user.status == 1 ? 'Hoạt động' : 'Khóa'}</td></tr>
        </table>
    </div>
</div>
</body>
</html>
