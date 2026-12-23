<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<html>
<head>
    <title>Chi tiết Sản phẩm - ${product.productName}</title>
</head>
<body>
<div class="mb-3">
    <a href="${pageContext.request.contextPath}/products" class="btn btn-outline-secondary">
        <i class="bi bi-arrow-left me-1"></i>Quay lại danh sách Sản phẩm
    </a>
</div>

<div class="card shadow-sm border-0 rounded-4">
    <div class="card-header bg-white py-3">
        <h4 class="mb-0 fw-bold"><i class="bi bi-info-circle me-2 text-primary"></i>Chi tiết Sản phẩm</h4>
    </div>
    <div class="card-body p-4">
        <table class="table table-bordered align-middle mb-0">
            <tbody>
            <tr>
                <td style="width: 280px;" class="text-center bg-light p-4">
                    <img src="${pageContext.request.contextPath}${product.images}"
                         alt="${product.productName}" class="product-detail-img shadow-sm">
                </td>
                <td class="p-4">
                    <div class="mb-2 fs-5"><strong>Tên sản phẩm:</strong> <span class="text-primary fw-bold">${product.productName}</span></div>
                    <div class="mb-2"><strong>Mã sản phẩm:</strong> ${product.productCode}</div>
                    <div class="mb-2"><strong>Danh mục:</strong> <span class="badge bg-info-subtle text-dark fs-6">${product.category.categoryName}</span></div>
                    <div class="mb-2">
                        <strong>Giá:</strong>
                        <span class="text-danger fw-bold fs-5">
                            <fmt:formatNumber value="${product.price}" type="number" groupingUsed="true"/> VNĐ
                        </span>
                    </div>
                    <div class="mb-2"><strong>Amount:</strong> ${product.amount}</div>
                    <div class="mb-2"><strong>Cửa hàng (Seller):</strong> Mã cửa hàng ${product.seller.sellerId} – ${product.seller.sellername}</div>
                    <div class="mt-3 p-3 bg-light rounded-3">
                        <strong>Description:</strong>
                        <p class="mb-0 mt-1">${product.description}</p>
                    </div>
                </td>
            </tr>
            </tbody>
        </table>
    </div>
</div>
</body>
</html>
