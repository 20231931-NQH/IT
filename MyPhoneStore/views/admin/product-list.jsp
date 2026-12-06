<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="admin-header.jsp" />

<h2>Quản lý sản phẩm</h2>
<a class="btn" href="${pageContext.request.contextPath}/admin/products?action=add">+ Thêm sản phẩm mới</a>

<table class="mt-20">
    <tr>
        <th>Ảnh</th><th>Tên</th><th>Hãng</th><th>Giá bán</th><th>Tồn kho</th><th>Trạng thái</th><th></th>
    </tr>
    <c:forEach var="p" items="${products}">
        <tr>
            <td><img src="${pageContext.request.contextPath}/product-images/${p.image}"
                     onerror="this.src='${pageContext.request.contextPath}/assets/images/no-image.png'"
                     style="width:50px; height:50px; object-fit:contain;"></td>
            <td>${p.name}</td>
            <td>${p.brandName}</td>
            <td><fmt:formatNumber value="${p.finalPrice}" pattern="#,###"/> đ</td>
            <td>${p.quantity}</td>
            <td>${p.status == 1 ? 'Đang bán' : 'Ngừng bán'}</td>
            <td>
                <a class="btn btn-outline" href="${pageContext.request.contextPath}/admin/products?action=edit&id=${p.id}">Sửa</a>
                <a class="btn btn-danger" href="${pageContext.request.contextPath}/admin/products?action=delete&id=${p.id}"
                   onclick="return confirm('Ngừng bán sản phẩm này?');">Xóa</a>
            </td>
        </tr>
    </c:forEach>
</table>

<jsp:include page="admin-footer.jsp" />
