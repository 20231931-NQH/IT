<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="header.jsp" />

<!-- Thanh tien trinh - dong bo voi trang checkout -->
<div class="checkout-steps">
    <div class="step active"><span class="dot">1</span> Giỏ hàng</div>
    <div class="step-line"></div>
    <div class="step"><span class="dot">2</span> Thông tin giao hàng</div>
    <div class="step-line"></div>
    <div class="step"><span class="dot">3</span> Hoàn tất</div>
</div>

<c:set var="cart" value="${sessionScope.cart}" />
<c:choose>
<c:when test="${empty cart}">
    <div class="empty-cart">
        <div class="empty-cart-icon">🛒</div>
        <h3>Giỏ hàng của bạn đang trống</h3>
        <p>Khám phá hàng chục mẫu điện thoại đang có mặt tại MYPHONE.</p>
        <a class="btn" href="${pageContext.request.contextPath}/products">Khám phá sản phẩm</a>
    </div>
</c:when>
<c:otherwise>
    <c:set var="total" value="${0}" />
    <c:set var="itemCount" value="${0}" />
    <div class="cart-layout">
        <div class="cart-items">
            <h2 class="cart-title">Giỏ hàng của bạn <span class="cart-title-count">(${cart.size()} sản phẩm)</span></h2>

            <c:forEach var="entry" items="${cart}">
                <c:set var="item" value="${entry.value}" />
                <c:set var="total" value="${total + item.subTotal}" />
                <c:set var="itemCount" value="${itemCount + item.quantity}" />
                <div class="cart-row">
                    <img src="${pageContext.request.contextPath}/product-images/${item.product.image}"
                         onerror="this.src='${pageContext.request.contextPath}/assets/images/no-image.png'"
                         alt="${item.product.name}">

                    <div class="cart-row-info">
                        <a class="cart-name" href="${pageContext.request.contextPath}/product-detail?id=${item.product.id}">${item.product.name}</a>
                        <c:if test="${not empty item.color}">
                            <span class="cart-color-tag">Màu: ${item.color}</span>
                        </c:if>
                        <div class="cart-price">
                            <fmt:formatNumber value="${item.product.finalPrice}" pattern="#,###"/> đ
                            <c:if test="${item.product.hasDiscount()}">
                                <span class="price-old"><fmt:formatNumber value="${item.product.price}" pattern="#,###"/> đ</span>
                            </c:if>
                        </div>
                    </div>

                    <form action="${pageContext.request.contextPath}/cart" method="get" class="qty-form">
                        <input type="hidden" name="action" value="update">
                        <input type="hidden" name="productId" value="${item.product.id}">
                        <input type="hidden" name="color" value="${item.color}">
                        <div class="qty-stepper">
                            <button type="button" onclick="stepCartQty(this, -1)">−</button>
                            <input type="number" name="quantity" value="${item.quantity}" min="1" readonly>
                            <button type="button" onclick="stepCartQty(this, 1)">+</button>
                        </div>
                    </form>

                    <div class="cart-subtotal"><fmt:formatNumber value="${item.subTotal}" pattern="#,###"/> đ</div>

                    <a class="remove-icon-btn" title="Xóa khỏi giỏ hàng"
                       href="${pageContext.request.contextPath}/cart?action=remove&productId=${item.product.id}&color=${item.color}">🗑</a>
                </div>
            </c:forEach>

            <a class="btn btn-outline back-shopping-link" href="${pageContext.request.contextPath}/products">← Tiếp tục mua sắm</a>
        </div>

        <div class="order-summary">
            <h3>Tóm tắt đơn hàng</h3>
            <div class="row"><span>Tạm tính (${itemCount} sản phẩm)</span><span><fmt:formatNumber value="${total}" pattern="#,###"/> đ</span></div>
            <div class="row"><span>Phí vận chuyển</span><span>Tính ở bước sau</span></div>
            <div class="row total"><span>Tổng tạm tính</span><span><fmt:formatNumber value="${total}" pattern="#,###"/> đ</span></div>
            <a class="btn checkout-cta" href="${pageContext.request.contextPath}/checkout">Tiến hành đặt hàng →</a>
            <div class="summary-trust">
                <span>🔒 Thanh toán an toàn</span>
                <span>↺ Đổi trả trong 7 ngày</span>
            </div>
        </div>
    </div>

    <script>
        function stepCartQty(btn, delta) {
            var form = btn.closest('.qty-form');
            var input = form.querySelector('input[name="quantity"]');
            var val = parseInt(input.value, 10) + delta;
            if (val < 1) val = 1;
            input.value = val;
            form.submit();
        }
    </script>
</c:otherwise>
</c:choose>

<jsp:include page="footer.jsp" />
