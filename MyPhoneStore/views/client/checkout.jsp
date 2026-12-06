<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="header.jsp" />

<!-- Thanh tien trinh cac buoc -->
<div class="checkout-steps">
    <div class="step done"><span class="dot">✓</span> Giỏ hàng</div>
    <div class="step-line"></div>
    <div class="step active"><span class="dot">2</span> Thông tin giao hàng</div>
    <div class="step-line"></div>
    <div class="step"><span class="dot">3</span> Hoàn tất</div>
</div>

<c:if test="${not empty error}">
    <div class="error-msg">${error}</div>
</c:if>

<div class="cart-layout">
    <div class="cart-items">
        <form action="${pageContext.request.contextPath}/checkout" method="post" id="checkoutForm">

            <div class="checkout-section">
                <h3><span class="section-num">1</span> Thông tin người nhận</h3>
                <div class="form-group">
                    <label>Họ và tên người nhận</label>
                    <input type="text" name="shippingName" value="${sessionScope.user.fullName}" required>
                </div>
                <div class="form-group">
                    <label>Số điện thoại</label>
                    <input type="text" name="shippingPhone" value="${sessionScope.user.phone}" required>
                </div>
                <div class="form-group">
                    <label>Địa chỉ nhận hàng</label>
                    <input type="text" name="shippingAddress" value="${sessionScope.user.address}" required>
                </div>
                <div class="form-group">
                    <label>Ghi chú cho đơn hàng (tùy chọn)</label>
                    <textarea name="note" rows="3" placeholder="Ví dụ: giao giờ hành chính, gọi trước khi giao..."></textarea>
                </div>
            </div>

            <div class="checkout-section">
                <h3><span class="section-num">2</span> Phương thức thanh toán</h3>
                <label class="payment-option">
                    <input type="radio" name="paymentMethod" value="COD" checked>
                    <div class="payment-option-body">
                        <span class="payment-icon">💵</span>
                        <div>
                            <div class="payment-title">Thanh toán khi nhận hàng (COD)</div>
                            <div class="payment-desc">Kiểm tra hàng trước khi thanh toán tiền mặt cho nhân viên giao hàng</div>
                        </div>
                    </div>
                </label>
                <label class="payment-option">
                    <input type="radio" name="paymentMethod" value="BANK_TRANSFER" onclick="toggleBankInfo(true)" onchange="toggleBankInfo(this.checked)">
                    <div class="payment-option-body">
                        <span class="payment-icon">🏦</span>
                        <div>
                            <div class="payment-title">Chuyển khoản ngân hàng</div>
                            <div class="payment-desc">Chuyển khoản trước, đơn hàng được xử lý sau khi xác nhận thanh toán</div>
                        </div>
                    </div>
                </label>
                <div id="bankInfoBox" class="bank-info" style="display:none;">
                    Ngân hàng: <b>${applicationScope.bankName}</b> — Số TK: <b>${applicationScope.bankAccountNumber}</b> — Chủ TK: <b>${applicationScope.bankAccountName}</b><br>
                    Mã QR chuyển khoản chính xác số tiền sẽ được hiển thị ngay sau khi bạn đặt hàng thành công.
                </div>
            </div>

            <button type="submit" class="btn checkout-cta">Xác nhận đặt hàng</button>
            <p style="text-align:center; color:var(--text-mute); font-size:12.5px; margin-top:10px;">
                Bằng việc đặt hàng, bạn đồng ý với điều khoản mua hàng của MYPHONE.
            </p>
        </form>
    </div>

    <div class="order-summary">
        <h3>Đơn hàng của bạn</h3>
        <c:set var="total" value="${0}" />
        <c:forEach var="entry" items="${sessionScope.cart}">
            <c:set var="item" value="${entry.value}" />
            <c:set var="total" value="${total + item.subTotal}" />
            <div class="summary-item">
                <img src="${pageContext.request.contextPath}/product-images/${item.product.image}"
                     onerror="this.src='${pageContext.request.contextPath}/assets/images/no-image.png'">
                <div class="summary-item-info">
                    <div class="summary-item-name">${item.product.name}</div>
                    <div class="summary-item-qty">Số lượng: ${item.quantity}
                        <c:if test="${not empty item.color}"> · <span class="summary-item-color">${item.color}</span></c:if>
                    </div>
                </div>
                <div class="summary-item-price"><fmt:formatNumber value="${item.subTotal}" pattern="#,###"/> đ</div>
            </div>
        </c:forEach>
        <div class="row"><span>Tạm tính</span><span><fmt:formatNumber value="${total}" pattern="#,###"/> đ</span></div>
        <div class="row"><span>Phí vận chuyển</span><span>Miễn phí</span></div>
        <div class="row total"><span>Tổng cộng</span><span><fmt:formatNumber value="${total}" pattern="#,###"/> đ</span></div>
        <div class="summary-trust">
            <span>🔒 Thanh toán an toàn</span>
            <span>↺ Đổi trả 7 ngày</span>
        </div>
    </div>
</div>

<script>
    function toggleBankInfo(show) {
        document.getElementById('bankInfoBox').style.display = show ? 'block' : 'none';
    }
    document.querySelectorAll('input[name="paymentMethod"]').forEach(function (radio) {
        radio.addEventListener('change', function () {
            toggleBankInfo(this.value === 'BANK_TRANSFER');
        });
    });
</script>

<jsp:include page="footer.jsp" />
