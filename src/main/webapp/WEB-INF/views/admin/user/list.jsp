<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head>
    <title>Quản lý Users</title>
</head>
<body>
<div class="d-flex justify-content-between align-items-center mb-3">
    <h3 class="fw-bold mb-0"><i class="bi bi-people me-2 text-primary"></i>Quản lý Users (CRUD &amp; Phân trang)</h3>
    <a href="${pageContext.request.contextPath}/admin/users/create" class="btn btn-primary">
        <i class="bi bi-person-plus me-1"></i>Thêm User mới
    </a>
</div>

<div class="card shadow-sm border-0 rounded-3 mb-3">
    <div class="card-body">
        <form action="${pageContext.request.contextPath}/admin/users" method="get" class="row g-2">
            <div class="col-md-8">
                <input type="text" name="keyword" class="form-control" value="${keyword}" placeholder="Tìm theo username hoặc họ tên...">
            </div>
            <div class="col-md-4 d-flex gap-2">
                <button type="submit" class="btn btn-primary flex-grow-1"><i class="bi bi-search me-1"></i>Tìm kiếm</button>
                <a href="${pageContext.request.contextPath}/admin/users" class="btn btn-outline-secondary">Đặt lại</a>
            </div>
        </form>
    </div>
</div>

<div class="card shadow-sm border-0 rounded-3">
    <div class="card-body p-0">
        <div class="table-responsive">
            <table class="table table-hover align-middle mb-0">
                <thead class="table-light">
                <tr>
                    <th>ID</th>
                    <th>Username</th>
                    <th>Họ và tên</th>
                    <th>Email</th>
                    <th>Vai trò (Role)</th>
                    <th>Trạng thái</th>
                    <th class="text-center">Thao tác</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach items="${userPage.content}" var="u">
                    <tr>
                        <td>#${u.userId}</td>
                        <td class="fw-semibold">${u.username}</td>
                        <td>${u.fullname}</td>
                        <td>${u.email}</td>
                        <td><span class="badge bg-info-subtle text-dark">${u.role != null ? u.role.roleName : 'N/A'}</span></td>
                        <td>
                            <c:choose>
                                <c:when test="${u.status == 1}"><span class="badge bg-success">Hoạt động</span></c:when>
                                <c:otherwise><span class="badge bg-secondary">Khóa</span></c:otherwise>
                            </c:choose>
                        </td>
                        <td class="text-center">
                            <a href="${pageContext.request.contextPath}/admin/users/detail/${u.userId}" class="btn btn-sm btn-outline-info me-1" title="Xem">
                                <i class="bi bi-eye"></i>
                            </a>
                            <a href="${pageContext.request.contextPath}/admin/users/edit/${u.userId}" class="btn btn-sm btn-outline-warning me-1" title="Sửa">
                                <i class="bi bi-pencil-square"></i>
                            </a>
                            <a href="${pageContext.request.contextPath}/admin/users/delete/${u.userId}"
                               class="btn btn-sm btn-outline-danger"
                               onclick="return confirm('Bạn có chắc muốn xóa User #${u.userId}?');" title="Xóa">
                                <i class="bi bi-trash"></i>
                            </a>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>
    </div>

    <c:if test="${userPage.totalPages > 1}">
        <div class="card-footer bg-white d-flex justify-content-between align-items-center py-3">
            <span class="small text-muted">Trang ${currentPage + 1} / ${userPage.totalPages} (Tổng ${userPage.totalElements} users)</span>
            <nav>
                <ul class="pagination pagination-sm mb-0">
                    <li class="page-item ${currentPage == 0 ? 'disabled' : ''}">
                        <a class="page-link" href="?keyword=${keyword}&page=${currentPage - 1}">Trước</a>
                    </li>
                    <c:forEach begin="0" end="${userPage.totalPages - 1}" var="i">
                        <li class="page-item ${i == currentPage ? 'active' : ''}">
                            <a class="page-link" href="?keyword=${keyword}&page=${i}">${i + 1}</a>
                        </li>
                    </c:forEach>
                    <li class="page-item ${currentPage + 1 >= userPage.totalPages ? 'disabled' : ''}">
                        <a class="page-link" href="?keyword=${keyword}&page=${currentPage + 1}">Sau</a>
                    </li>
                </ul>
            </nav>
        </div>
    </c:if>
</div>
</body>
</html>
