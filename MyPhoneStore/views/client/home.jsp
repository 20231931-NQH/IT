<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="header.jsp" />

<div class="hero">
    <h1>Điện thoại chính hãng — Cam kết giá RẺ</h1>
    <p>Bảo hành 12–18 tháng toàn quốc · Hỗ trợ trả góp 0% · Giao nhanh nội thành</p>
</div>

<div class="brand-chips">
    <a class="brand-chip ${empty brandId ? 'active' : ''}" href="${pageContext.request.contextPath}/products">Tất cả</a>
    <c:forEach var="b" items="${brands}">
        <a class="brand-chip ${brandId == b.id ? 'active' : ''}"
           href="${pageContext.request.contextPath}/products?brandId=${b.id}">${b.name}</a>
    </c:forEach>
</div>

<form class="filter-bar" action="${pageContext.request.contextPath}/products" method="get">
    <input type="text" name="keyword" placeholder="Tìm kiếm tên điện thoại..." value="${keyword}">

    <select name="brandId">
        <option value="">-- Tất cả hãng --</option>
        <c:forEach var="b" items="${brands}">
            <option value="${b.id}" ${brandId == b.id ? 'selected' : ''}>${b.name}</option>
        </c:forEach>
    </select>

    <select name="categoryId">
        <option value="">-- Tất cả danh mục --</option>
        <c:forEach var="cat" items="${categories}">
            <option value="${cat.id}" ${categoryId == cat.id ? 'selected' : ''}>${cat.name}</option>
        </c:forEach>
    </select>

    <button type="submit" class="btn">Tìm kiếm</button>
</form>

<c:if test="${empty products}">
    <p>Không tìm thấy sản phẩm nào phù hợp.</p>
</c:if>

<div class="product-grid">
    <c:forEach var="p" items="${products}">
        <a class="product-card" href="${pageContext.request.contextPath}/product-detail?id=${p.id}">
            <c:if test="${p.hasDiscount()}">
                <span class="discount-badge">-${p.discountPercent}%</span>
            </c:if>
            <img src="${pageContext.request.contextPath}/product-images/${p.image}"
                 onerror="this.src='${pageContext.request.contextPath}/assets/images/no-image.png'"
                 alt="${p.name}">
            <h3>${p.name}</h3>
            <div class="spec-chips">
                <c:if test="${not empty p.ram}"><span class="spec-chip">${p.ram}</span></c:if>
                <c:if test="${not empty p.rom}"><span class="spec-chip">${p.rom}</span></c:if>
            </div>
            <div>
                <c:if test="${p.hasDiscount()}">
                    <span class="price-old"><fmt:formatNumber value="${p.price}" pattern="#,###"/> đ</span>
                </c:if>
                <span class="price-new"><fmt:formatNumber value="${p.finalPrice}" pattern="#,###"/> đ</span>
            </div>
            <div class="installment-tag">Trả góp 0% qua thẻ tín dụng</div>
            <div class="buy-now-tag">Mua ngay</div>
        </a>
    </c:forEach>
</div>

<!-- Phan trang -->
<div class="pagination">
    <c:forEach begin="1" end="${totalPages}" var="i">
        <a href="${pageContext.request.contextPath}/products?page=${i}&keyword=${keyword}&brandId=${brandId}&categoryId=${categoryId}"
           class="${i == currentPage ? 'active' : ''}">${i}</a>
    </c:forEach>
</div>

<div class="trust-bar">
    <div class="trust-item">
        <div class="icon">✓</div>
        <div><h4>Hàng chính hãng</h4><p>100% sản phẩm có tem, phiếu bảo hành chính hãng</p></div>
    </div>
    <div class="trust-item">
        <div class="icon">↺</div>
        <div><h4>Đổi trả 7 ngày</h4><p>Đổi trả miễn phí nếu lỗi do nhà sản xuất</p></div>
    </div>
    <div class="trust-item">
        <div class="icon">⚡</div>
        <div><h4>Giao nhanh 2 giờ</h4><p>Nội thành, áp dụng cho đơn đặt trước 17h</p></div>
    </div>
    <div class="trust-item">
        <div class="icon">☎</div>
        <div><h4>Hỗ trợ 24/7</h4><p>Tổng đài tư vấn miễn phí: 1900 6868</p></div>
    </div>
</div>

<jsp:include page="footer.jsp" />
