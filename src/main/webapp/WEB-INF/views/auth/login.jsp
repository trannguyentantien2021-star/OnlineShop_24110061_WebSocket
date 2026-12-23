<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head>
    <title>Đăng nhập</title>
</head>
<body>
<div class="row justify-content-center mt-3">
    <div class="col-md-5">
        <div class="card shadow-sm border-0 rounded-4">
            <div class="card-body p-4 p-md-5">
                <div class="text-center mb-4">
                    <i class="bi bi-person-lock text-primary display-5"></i>
                    <h3 class="fw-bold mt-2">Đăng nhập hệ thống</h3>
                </div>

                <form action="${pageContext.request.contextPath}/login" method="post">
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Tên đăng nhập</label>
                        <input type="text" name="username" class="form-control" value="${username}"
                               placeholder="Nhập username..." required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Mật khẩu</label>
                        <input type="password" name="password" class="form-control" placeholder="Nhập mật khẩu..." required>
                    </div>
                    <div class="d-grid mt-4">
                        <button type="submit" class="btn btn-primary btn-lg">
                            <i class="bi bi-box-arrow-in-right me-2"></i>Đăng nhập
                        </button>
                    </div>
                </form>

                <div class="alert alert-info small mt-4 mb-2">
                    <div class="fw-bold mb-1">Tài khoản mẫu (Mật khẩu chung: <code>123456</code>):</div>
                    <div>• Admin: <code>admin</code></div>
                    <div>• Seller: <code>seller1</code></div>
                    <div>• User: <code>24110061</code></div>
                </div>

                <div class="text-center mt-3">
                    <span class="text-muted small">Chưa có tài khoản?</span>
                    <a href="${pageContext.request.contextPath}/register" class="small fw-semibold text-decoration-none">Đăng ký ngay</a>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>
