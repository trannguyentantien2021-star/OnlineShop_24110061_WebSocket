<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head>
    <title>${pageTitle}</title>
</head>
<body>
<div class="card shadow-sm border-0 rounded-4" style="max-width: 720px;">
    <div class="card-header bg-white py-3">
        <h4 class="mb-0 fw-bold">${pageTitle}</h4>
    </div>
    <div class="card-body p-4">
        <form action="${pageContext.request.contextPath}/admin/users/save" method="post">
            <input type="hidden" name="userId" value="${user.userId}">
            <div class="row g-3">
                <div class="col-md-6">
                    <label class="form-label fw-semibold">Username *</label>
                    <input type="text" name="username" class="form-control" value="${user.username}" required>
                </div>
                <div class="col-md-6">
                    <label class="form-label fw-semibold">Họ và tên *</label>
                    <input type="text" name="fullname" class="form-control" value="${user.fullname}" required>
                </div>
                <div class="col-md-6">
                    <label class="form-label fw-semibold">Email *</label>
                    <input type="email" name="email" class="form-control" value="${user.email}" required>
                </div>
                <div class="col-md-6">
                    <label class="form-label fw-semibold">Số điện thoại</label>
                    <input type="text" name="phone" class="form-control" value="${user.phone}">
                </div>
                <div class="col-md-6">
                    <label class="form-label fw-semibold">Mật khẩu ${user.userId != null ? '(để trống nếu giữ nguyên)' : '*'}</label>
                    <input type="password" name="password" class="form-control" ${user.userId == null ? 'required' : ''}>
                </div>
                <div class="col-md-6">
                    <label class="form-label fw-semibold">Vai trò (Role) *</label>
                    <select name="roleId" class="form-select" required>
                        <c:forEach items="${roles}" var="r">
                            <option value="${r.roleId}" ${user.role != null && user.role.roleId == r.roleId ? 'selected' : ''}>
                                ${r.roleName}
                            </option>
                        </c:forEach>
                    </select>
                </div>
                <div class="col-md-6">
                    <label class="form-label fw-semibold">Cửa hàng (Seller - nếu có)</label>
                    <select name="sellerId" class="form-select">
                        <option value="">-- Không thuộc Seller --</option>
                        <c:forEach items="${sellers}" var="s">
                            <option value="${s.sellerId}" ${user.seller != null && user.seller.sellerId == s.sellerId ? 'selected' : ''}>
                                ${s.sellername}
                            </option>
                        </c:forEach>
                    </select>
                </div>
                <div class="col-md-6">
                    <label class="form-label fw-semibold">Trạng thái</label>
                    <select name="status" class="form-select">
                        <option value="1" ${user.status == null || user.status == 1 ? 'selected' : ''}>Hoạt động (1)</option>
                        <option value="0" ${user.status == 0 ? 'selected' : ''}>Khóa (0)</option>
                    </select>
                </div>
            </div>
            <div class="d-flex justify-content-between mt-4">
                <a href="${pageContext.request.contextPath}/admin/users" class="btn btn-outline-secondary">Quay lại</a>
                <button type="submit" class="btn btn-primary"><i class="bi bi-save me-1"></i>Lưu User</button>
            </div>
        </form>
    </div>
</div>
</body>
</html>
