<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="admin-header.jsp" />

<h2>${empty product ? 'Thêm sản phẩm mới' : 'Sửa sản phẩm'}</h2>

<form action="${pageContext.request.contextPath}/admin/products?action=save" method="post"
      enctype="multipart/form-data" style="background:#fff; padding:20px; border-radius:10px; max-width:600px;">

    <c:if test="${not empty product}">
        <input type="hidden" name="id" value="${product.id}">
        <input type="hidden" name="oldImage" value="${product.image}">
    </c:if>

    <div class="form-group">
        <label>Tên sản phẩm</label>
        <input type="text" name="name" value="${product.name}" required>
    </div>

    <div class="form-group">
        <label>Hãng</label>
        <select name="brandId" required>
            <c:forEach var="b" items="${brands}">
                <option value="${b.id}" ${product.brandId == b.id ? 'selected' : ''}>${b.name}</option>
            </c:forEach>
        </select>
    </div>

    <div class="form-group">
        <label>Danh mục</label>
        <select name="categoryId" required>
            <c:forEach var="cat" items="${categories}">
                <option value="${cat.id}" ${product.categoryId == cat.id ? 'selected' : ''}>${cat.name}</option>
            </c:forEach>
        </select>
    </div>

    <div class="form-group">
        <label>Giá gốc (VNĐ)</label>
        <input type="number" step="1000" name="price" value="${product.price}" required>
    </div>

    <div class="form-group">
        <label>Giá khuyến mãi (bỏ trống nếu không giảm giá)</label>
        <input type="number" step="1000" name="discountPrice" value="${product.discountPrice}">
    </div>

    <div class="form-group">
        <label>Số lượng tồn kho</label>
        <input type="number" name="quantity" value="${product.quantity}" required>
    </div>

    <div class="form-group">
        <label>RAM</label>
        <input type="text" name="ram" value="${product.ram}" placeholder="VD: 8GB">
    </div>
    <div class="form-group">
        <label>Bộ nhớ (ROM)</label>
        <input type="text" name="rom" value="${product.rom}" placeholder="VD: 128GB">
    </div>
    <div class="form-group">
        <label>Kích thước màn hình</label>
        <input type="text" name="screenSize" value="${product.screenSize}" placeholder="VD: 6.5 inch">
    </div>
    <div class="form-group">
        <label>Pin</label>
        <input type="text" name="battery" value="${product.battery}" placeholder="VD: 5000mAh">
    </div>
    <div class="form-group">
        <label>Hệ điều hành</label>
        <input type="text" name="os" value="${product.os}" placeholder="VD: Android 14">
    </div>

    <div class="form-group">
        <label>Màu sắc có sẵn (cách nhau bởi dấu phẩy)</label>
        <input type="text" name="colors" value="${product.colors}" placeholder="VD: Đen Titan, Trắng Titan, Xanh Titan">
    </div>

    <div class="form-group">
        <label>Điểm nổi bật (mỗi dòng 1 ý, sẽ hiện dạng gạch đầu dòng)</label>
        <textarea name="highlights" rows="4" placeholder="VD: Chip A17 Pro mạnh mẽ&#10;Camera 48MP zoom quang học 5x">${product.highlights}</textarea>
    </div>

    <div class="form-group">
        <label>Mô tả chi tiết sản phẩm</label>
        <textarea name="description" rows="6">${product.description}</textarea>
    </div>

    <div class="form-group">
        <label>Hình ảnh sản phẩm ${not empty product ? '(để trống nếu giữ ảnh cũ)' : ''}</label>
        <input type="file" name="imageFile" accept="image/*">
        <c:if test="${not empty product.image}">
            <p>Ảnh hiện tại:</p>
            <img src="${pageContext.request.contextPath}/product-images/${product.image}"
                 onerror="this.src='${pageContext.request.contextPath}/assets/images/no-image.png'"
                 style="width:100px; height:100px; object-fit:contain; background:#F6F6F8; border-radius:8px; padding:6px;">
        </c:if>
    </div>

    <button type="submit" class="btn">Lưu sản phẩm</button>
    <a class="btn btn-outline" href="${pageContext.request.contextPath}/admin/products">Hủy</a>
</form>

<jsp:include page="admin-footer.jsp" />
