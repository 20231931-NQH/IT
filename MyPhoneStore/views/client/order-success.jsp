<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="header.jsp" />

<div style="background:#fff; border:1px solid var(--border); padding:56px 30px; border-radius:var(--radius-lg); text-align:center; max-width:520px; margin:20px auto;">
    <c:choose>
        <c:when test="${not empty qrUrl}">
            <div style="width:56px; height:56px; border-radius:50%; background:#F3E8FF; color:#6B21A8; font-size:26px; display:flex; align-items:center; justify-content:center; margin:0 auto 18px;">⏳</div>
            <h1 style="font-size:22px; margin-bottom:10px;">Đơn hàng đã được ghi nhận</h1>
            <p style="color:var(--text-mute);">
                Mã đơn hàng của bạn là <b style="color:var(--text);">#${orderId}</b>.
                Đơn đang ở trạng thái <b style="color:#6B21A8;">Chờ thanh toán</b> —
                vui lòng chuyển khoản theo mã QR bên dưới, cửa hàng sẽ xác nhận và
                chuyển đơn sang trạng thái <b>Đã xác nhận</b> ngay sau khi nhận được tiền.
            </p>
        </c:when>
        <c:otherwise>
            <div style="width:56px; height:56px; border-radius:50%; background:#EDFBF3; color:#2FA968; font-size:26px; display:flex; align-items:center; justify-content:center; margin:0 auto 18px;">✓</div>
            <h1 style="font-size:22px; margin-bottom:10px;">Đặt hàng thành công</h1>
            <p style="color:var(--text-mute);">Mã đơn hàng của bạn là <b style="color:var(--text);">#${orderId}</b>. Chúng tôi sẽ liên hệ xác nhận trong thời gian sớm nhất.</p>
        </c:otherwise>
    </c:choose>

    <c:if test="${not empty qrUrl}">
        <div class="qr-box">
            <p style="font-weight:600; margin-bottom:10px;">Quét mã QR để chuyển khoản</p>
            <img src="${qrUrl}" alt="Mã QR chuyển khoản" class="qr-image">
            <p class="qr-note">
                Số tiền: <b><fmt:formatNumber value="${order.totalAmount}" pattern="#,###"/> đ</b><br>
                Nội dung chuyển khoản đã được điền sẵn trong mã QR — chỉ cần mở app ngân hàng và quét.<br>
                <b>Lưu ý:</b> đơn hàng chỉ được xử lý sau khi cửa hàng xác nhận đã nhận tiền, không tự động.
            </p>
        </div>
    </c:if>

    <div style="margin-top:20px; display:flex; gap:10px; justify-content:center; flex-wrap:wrap;">
        <a class="btn" href="${pageContext.request.contextPath}/order-history">Xem đơn hàng của tôi</a>
        <a class="btn btn-outline" href="${pageContext.request.contextPath}/products">Tiếp tục mua sắm</a>
    </div>
</div>

<jsp:include page="footer.jsp" />
