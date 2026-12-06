<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="header.jsp" />

<h2>Chi tiết đơn hàng #${order.id}</h2>
<p><b>Trạng thái:</b> <span class="badge badge-${order.status}">
    <c:choose>
        <c:when test="${order.status == 'AWAITING_PAYMENT'}">Chờ thanh toán</c:when>
        <c:when test="${order.status == 'PENDING'}">Chờ xử lý</c:when>
        <c:when test="${order.status == 'CONFIRMED'}">Đã xác nhận</c:when>
        <c:when test="${order.status == 'SHIPPING'}">Đang giao hàng</c:when>
        <c:when test="${order.status == 'COMPLETED'}">Hoàn thành</c:when>
        <c:when test="${order.status == 'CANCELLED'}">Đã hủy</c:when>
        <c:otherwise>${order.status}</c:otherwise>
    </c:choose>
</span></p>
<c:if test="${order.status == 'AWAITING_PAYMENT'}">
    <div class="error-msg" style="background:#F3E8FF; color:#6B21A8; border-color:#E9D5FF;">
        Đơn hàng đang chờ chúng tôi xác nhận đã nhận được tiền chuyển khoản. Trạng thái sẽ tự cập nhật sau khi cửa hàng xác nhận.
    </div>
</c:if>
<p><b>Người nhận:</b> ${order.shippingName} - ${order.shippingPhone}</p>
<p><b>Địa chỉ:</b> ${order.shippingAddress}</p>
<p><b>Phương thức thanh toán:</b> ${order.paymentMethod}</p>
<c:if test="${not empty order.note}"><p><b>Ghi chú:</b> ${order.note}</p></c:if>

<table>
    <tr><th>Sản phẩm</th><th>Đơn giá</th><th>Số lượng</th><th>Thành tiền</th></tr>
    <c:forEach var="d" items="${order.details}">
        <tr>
            <td>${d.productName}
                <c:if test="${not empty d.color}"><br><span class="cart-color-tag">Màu: ${d.color}</span></c:if>
            </td>
            <td><fmt:formatNumber value="${d.price}" pattern="#,###"/> đ</td>
            <td>${d.quantity}</td>
            <td><fmt:formatNumber value="${d.subTotal}" pattern="#,###"/> đ</td>
        </tr>
    </c:forEach>
</table>
<h3 class="text-right mt-20">Tổng cộng: <fmt:formatNumber value="${order.totalAmount}" pattern="#,###"/> đ</h3>

<a class="btn btn-outline" href="${pageContext.request.contextPath}/order-history">Quay lại</a>

<jsp:include page="footer.jsp" />
