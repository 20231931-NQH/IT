<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="admin-header.jsp" />

<h2>Chi tiết đơn hàng #${order.id}</h2>

<c:if test="${order.status == 'AWAITING_PAYMENT'}">
    <div class="error-msg" style="background:#F3E8FF; color:#6B21A8; border-color:#E9D5FF;">
        ⏳ <b>Đơn này đang chờ chuyển khoản.</b> Vui lòng kiểm tra sao kê ngân hàng thật với nội dung
        chuyển khoản <b>"DH${order.id} ${order.shippingPhone}"</b> và đúng số tiền
        <b><fmt:formatNumber value="${order.totalAmount}" pattern="#,###"/> đ</b>.
        Chỉ đổi trạng thái sang "Đã xác nhận" sau khi chắc chắn đã nhận được tiền.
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

<form action="${pageContext.request.contextPath}/admin/orders" method="post" class="mt-20">
    <input type="hidden" name="orderId" value="${order.id}">
    <div class="form-group" style="max-width:300px;">
        <label>Cập nhật trạng thái đơn hàng</label>
        <select name="status">
            <option value="AWAITING_PAYMENT" ${order.status == 'AWAITING_PAYMENT' ? 'selected' : ''}>⏳ Chờ thanh toán (chưa xác nhận đã nhận tiền)</option>
            <option value="PENDING" ${order.status == 'PENDING' ? 'selected' : ''}>Chờ xử lý</option>
            <option value="CONFIRMED" ${order.status == 'CONFIRMED' ? 'selected' : ''}>Đã xác nhận</option>
            <option value="SHIPPING" ${order.status == 'SHIPPING' ? 'selected' : ''}>Đang giao hàng</option>
            <option value="COMPLETED" ${order.status == 'COMPLETED' ? 'selected' : ''}>Hoàn thành</option>
            <option value="CANCELLED" ${order.status == 'CANCELLED' ? 'selected' : ''}>Đã hủy</option>
        </select>
    </div>
    <button type="submit" class="btn">Cập nhật trạng thái</button>
</form>

<a class="btn btn-outline mt-20" href="${pageContext.request.contextPath}/admin/orders">Quay lại danh sách</a>

<jsp:include page="admin-footer.jsp" />
