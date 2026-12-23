<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<html>
<head>
    <title>${pageTitle}</title>
</head>
<body>
<div class="card shadow-sm border-0 rounded-4" style="max-width: 600px;">
    <div class="card-header bg-white py-3">
        <h4 class="mb-0 fw-bold">${pageTitle}</h4>
    </div>
    <div class="card-body p-4">
        <form action="${pageContext.request.contextPath}/admin/categories/save" method="post">
            <input type="hidden" name="categoryId" value="${category.categoryId}">
            <div class="mb-3">
                <label class="form-label fw-semibold">Tên danh mục *</label>
                <input type="text" name="categoryName" class="form-control" value="${category.categoryName}" required>
            </div>
            <div class="mb-3">
                <label class="form-label fw-semibold">Đường dẫn hình ảnh</label>
                <input type="text" name="images" class="form-control" value="${not empty category.images ? category.images : '/images/products/book1.svg'}">
            </div>
            <div class="mb-3">
                <label class="form-label fw-semibold">Trạng thái</label>
                <select name="status" class="form-select">
                    <option value="1" ${category.status == null || category.status == 1 ? 'selected' : ''}>Hiển thị (1)</option>
                    <option value="0" ${category.status == 0 ? 'selected' : ''}>Ẩn (0)</option>
                </select>
            </div>
            <div class="d-flex justify-content-between mt-4">
                <a href="${pageContext.request.contextPath}/admin/categories" class="btn btn-outline-secondary">Quay lại</a>
                <button type="submit" class="btn btn-primary"><i class="bi bi-save me-1"></i>Lưu Category</button>
            </div>
        </form>
    </div>
</div>
</body>
</html>
