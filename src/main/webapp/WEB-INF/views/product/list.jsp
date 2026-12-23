<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<html>
<head>
    <title>Sản phẩm theo Cửa hàng</title>
</head>
<body>
<div class="mb-4">
    <h3 class="fw-bold mb-1"><i class="bi bi-box-seam me-2 text-primary"></i>Tất cả Sản phẩm theo từng Cửa hàng</h3>
    <p class="text-muted small mb-0">Bấm vào tên sản phẩm để xem trang chi tiết sản phẩm</p>
</div>

<c:forEach items="${sellerProductsMap}" var="entry">
    <div class="card shadow-sm border-0 rounded-3 mb-4">
        <div class="card-header bg-dark text-white py-2 px-3 d-flex justify-content-between align-items-center">
            <span class="fw-bold fs-6">
                <i class="bi bi-shop me-2 text-warning"></i>Mã cửa hàng: ${entry.key.sellerId} – ${entry.key.sellername}
            </span>
            <span class="badge bg-primary">${entry.value.size()} sản phẩm</span>
        </div>
        <div class="card-body p-0">
            <table class="table table-bordered align-middle mb-0">
                <tbody>
                <c:forEach items="${entry.value}" var="p">
                    <tr>
                        <td style="width: 140px;" class="text-center bg-light">
                            <img src="${pageContext.request.contextPath}${p.images}" alt="${p.productName}" class="product-thumb">
                        </td>
                        <td class="p-3">
                            <div class="mb-1">
                                <strong>Tên sản phẩm:</strong>
                                <a href="${pageContext.request.contextPath}/products/detail/${p.productId}"
                                   class="fw-bold text-primary text-decoration-none fs-6">
                                    ${p.productName}
                                </a>
                            </div>
                            <div class="mb-1"><strong>Mã sản phẩm:</strong> ${p.productCode}</div>
                            <div class="mb-1"><strong>Danh mục:</strong> <span class="badge bg-secondary-subtle text-dark">${p.category.categoryName}</span></div>
                            <div class="mb-1">
                                <strong>Giá:</strong>
                                <span class="text-danger fw-bold">
                                    <fmt:formatNumber value="${p.price}" type="number" groupingUsed="true"/> VNĐ
                                </span>
                            </div>
                            <div><strong>Amount:</strong> ${p.amount}</div>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</c:forEach>
</body>
</html>
