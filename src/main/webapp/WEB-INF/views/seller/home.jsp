<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<html>
<head>
    <title>Trang chủ Seller</title>
</head>
<body>
<div class="p-4 mb-4 bg-white rounded-4 shadow-sm border border-info">
    <span class="badge bg-info text-dark mb-2">Kênh Người Bán (SELLER)</span>
    <h2 class="fw-bold mb-1">Xin chào, ${sessionScope.currentUser.fullname}!</h2>
    <c:if test="${not empty seller}">
        <p class="text-muted mb-0">
            Cửa hàng của bạn: <strong>Mã cửa hàng #${seller.sellerId} – ${seller.sellername}</strong>
        </p>
    </c:if>
</div>

<div class="card shadow-sm border-0 rounded-3">
    <div class="card-header bg-white py-3 d-flex justify-content-between align-items-center">
        <h5 class="mb-0 fw-bold"><i class="bi bi-box-seam me-2 text-primary"></i>Sản phẩm của cửa hàng</h5>
        <a href="${pageContext.request.contextPath}/products" class="btn btn-sm btn-outline-primary">Xem tất cả cửa hàng</a>
    </div>
    <div class="card-body">
        <div class="row g-3">
            <c:forEach items="${sellerProducts}" var="p">
                <div class="col-md-6">
                    <div class="card h-100 border">
                        <div class="card-body d-flex gap-3">
                            <img src="${pageContext.request.contextPath}${p.images}" alt="${p.productName}" class="product-thumb">
                            <div>
                                <h6 class="fw-bold mb-1">
                                    <a href="${pageContext.request.contextPath}/products/detail/${p.productId}" class="text-decoration-none">
                                        ${p.productName}
                                    </a>
                                </h6>
                                <div class="small text-muted">Mã sản phẩm: ${p.productCode}</div>
                                <div class="small">Danh mục: <strong>${p.category.categoryName}</strong></div>
                                <div class="text-danger fw-bold mt-1">
                                    Giá: <fmt:formatNumber value="${p.price}" type="number" groupingUsed="true"/> VNĐ
                                </div>
                                <div class="small text-muted">Amount: ${p.amount}</div>
                            </div>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>
</div>
</body>
</html>
