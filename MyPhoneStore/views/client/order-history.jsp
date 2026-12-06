<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="header.jsp" />

<h2>Đơn hàng của tôi</h2>

<c:choose>
<c:when test="${empty orders}">
    <p>Bạn chưa có đơn hàng nào.</p>
</c:when>
<c:otherwise>
    <table>
        <tr><th>Mã đơn</th><th>Ngày đặt</th><th>Tổng tiền</th><th>Trạng thái</th><th></th></tr>
        <c:forEach var="o" items="${orders}">
            <tr>
                <td>#${o.id}</td>
                <td><fmt:formatDate value="${o.orderDate}" pattern="dd/MM/yyyy HH:mm"/></td>
                <td><fmt:formatNumber value="${o.totalAmount}" pattern="#,###"/> đ</td>
                <td><span class="badge badge-${o.status}">
                    <c:choose>
                        <c:when test="${o.status == 'AWAITING_PAYMENT'}">Chờ thanh toán</c:when>
                        <c:when test="${o.status == 'PENDING'}">Chờ xử lý</c:when>
                        <c:when test="${o.status == 'CONFIRMED'}">Đã xác nhận</c:when>
                        <c:when test="${o.status == 'SHIPPING'}">Đang giao hàng</c:when>
                        <c:when test="${o.status == 'COMPLETED'}">Hoàn thành</c:when>
                        <c:when test="${o.status == 'CANCELLED'}">Đã hủy</c:when>
                        <c:otherwise>${o.status}</c:otherwise>
                    </c:choose>
                </span></td>
                <td><a class="btn btn-outline" href="${pageContext.request.contextPath}/order-history?id=${o.id}">Chi tiết</a></td>
            </tr>
        </c:forEach>
    </table>
</c:otherwise>
</c:choose>

<jsp:include page="footer.jsp" />
