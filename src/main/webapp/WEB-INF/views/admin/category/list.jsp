<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head>
    <title>Quản lý Category</title>
</head>
<body>
<div class="d-flex justify-content-between align-items-center mb-3">
    <h3 class="fw-bold mb-0"><i class="bi bi-tags me-2 text-primary"></i>Quản lý Category (CRUD &amp; Phân trang)</h3>
    <a href="${pageContext.request.contextPath}/admin/categories/create" class="btn btn-primary">
        <i class="bi bi-plus-circle me-1"></i>Thêm Category mới
    </a>
</div>

<div class="card shadow-sm border-0 rounded-3 mb-3">
    <div class="card-body">
        <form action="${pageContext.request.contextPath}/admin/categories" method="get" class="row g-2">
            <div class="col-md-8">
                <input type="text" name="keyword" class="form-control" value="${keyword}" placeholder="Tìm theo tên danh mục...">
            </div>
            <div class="col-md-4 d-flex gap-2">
                <button type="submit" class="btn btn-primary flex-grow-1"><i class="bi bi-search me-1"></i>Tìm kiếm</button>
                <a href="${pageContext.request.contextPath}/admin/categories" class="btn btn-outline-secondary">Đặt lại</a>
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
                    <th>Tên danh mục (CategoryName)</th>
                    <th>Hình ảnh</th>
                    <th>Trạng thái</th>
                    <th class="text-center">Thao tác</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach items="${categoryPage.content}" var="c">
                    <tr>
                        <td>#${c.categoryId}</td>
                        <td class="fw-semibold">${c.categoryName}</td>
                        <td class="small text-muted">${c.images}</td>
                        <td>
                            <c:choose>
                                <c:when test="${c.status == 1}"><span class="badge bg-success">Hiển thị</span></c:when>
                                <c:otherwise><span class="badge bg-secondary">Ẩn</span></c:otherwise>
                            </c:choose>
                        </td>
                        <td class="text-center">
                            <a href="${pageContext.request.contextPath}/admin/categories/detail/${c.categoryId}" class="btn btn-sm btn-outline-info me-1" title="Xem">
                                <i class="bi bi-eye"></i>
                            </a>
                            <a href="${pageContext.request.contextPath}/admin/categories/edit/${c.categoryId}" class="btn btn-sm btn-outline-warning me-1" title="Sửa">
                                <i class="bi bi-pencil-square"></i>
                            </a>
                            <a href="${pageContext.request.contextPath}/admin/categories/delete/${c.categoryId}"
                               class="btn btn-sm btn-outline-danger"
                               onclick="return confirm('Bạn có chắc muốn xóa Category #${c.categoryId}?');" title="Xóa">
                                <i class="bi bi-trash"></i>
                            </a>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>
    </div>

    <c:if test="${categoryPage.totalPages > 1}">
        <div class="card-footer bg-white d-flex justify-content-between align-items-center py-3">
            <span class="small text-muted">Trang ${currentPage + 1} / ${categoryPage.totalPages} (Tổng ${categoryPage.totalElements} danh mục)</span>
            <nav>
                <ul class="pagination pagination-sm mb-0">
                    <li class="page-item ${currentPage == 0 ? 'disabled' : ''}">
                        <a class="page-link" href="?keyword=${keyword}&page=${currentPage - 1}">Trước</a>
                    </li>
                    <c:forEach begin="0" end="${categoryPage.totalPages - 1}" var="i">
                        <li class="page-item ${i == currentPage ? 'active' : ''}">
                            <a class="page-link" href="?keyword=${keyword}&page=${i}">${i + 1}</a>
                        </li>
                    </c:forEach>
                    <li class="page-item ${currentPage + 1 >= categoryPage.totalPages ? 'disabled' : ''}">
                        <a class="page-link" href="?keyword=${keyword}&page=${currentPage + 1}">Sau</a>
                    </li>
                </ul>
            </nav>
        </div>
    </c:if>
</div>
</body>
</html>
