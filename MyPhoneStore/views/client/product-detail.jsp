<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%
    // EL khong hieu '\n' la ky tu xuong dong (chi hieu la 2 ky tu '\' va 'n').
    // Vi vay ta khai bao san 1 bien Java that su chua ky tu xuong dong,
    // roi dua vao pageContext de cac bieu thuc ${...} ben duoi dung lai.
    pageContext.setAttribute("newlineChar", "\n");
%>
<jsp:include page="header.jsp" />

<div class="breadcrumb">
    <a href="${pageContext.request.contextPath}/products">Trang chủ</a>
    <span class="sep">/</span>
    <a href="${pageContext.request.contextPath}/products?categoryId=${product.categoryId}">${product.categoryName}</a>
    <span class="sep">/</span>
    ${product.name}
</div>

<div class="pd-layout">
    <div class="pd-gallery">
        <img src="${pageContext.request.contextPath}/product-images/${product.image}"
             onerror="this.src='${pageContext.request.contextPath}/assets/images/no-image.png'"
             alt="${product.name}">
    </div>

    <div class="pd-info">
        <span class="pd-brand">${product.brandName}</span>
        <h1>${product.name}</h1>

        <div class="pd-price-row">
            <span class="price-new"><fmt:formatNumber value="${product.finalPrice}" pattern="#,###"/> đ</span>
            <c:if test="${product.hasDiscount()}">
                <span class="price-old"><fmt:formatNumber value="${product.price}" pattern="#,###"/> đ</span>
                <span class="discount-badge">-${product.discountPercent}%</span>
            </c:if>
        </div>
        <div class="installment-tag">Trả góp 0% lãi suất qua thẻ tín dụng</div>

        <c:if test="${not empty product.highlights}">
            <ul class="highlight-list">
                <c:forEach var="line" items="${fn:split(product.highlights, newlineChar)}">
                    <c:if test="${not empty fn:trim(line)}">
                        <li>${line}</li>
                    </c:if>
                </c:forEach>
            </ul>
        </c:if>

        <div class="pd-specs">
            <div><span class="label">RAM</span>${product.ram}</div>
            <div><span class="label">Bộ nhớ trong</span>${product.rom}</div>
            <div><span class="label">Màn hình</span>${product.screenSize}</div>
            <div><span class="label">Pin</span>${product.battery}</div>
            <div><span class="label">Hệ điều hành</span>${product.os}</div>
            <div><span class="label">Tình trạng</span>
                ${product.quantity > 0 ? 'Còn hàng' : 'Tạm hết hàng'}
            </div>
        </div>

        <c:if test="${product.quantity > 0}">
            <form id="addToCartForm" action="${pageContext.request.contextPath}/cart" method="get" class="pd-buybox-wrap">

                <c:if test="${not empty product.colors}">
                    <div class="color-picker">
                        <span class="color-picker-label">Chọn màu:</span>
                        <div class="color-options">
                            <c:set var="first" value="true" />
                            <c:forEach var="c" items="${fn:split(product.colors, ',')}">
                                <c:if test="${not empty fn:trim(c)}">
                                    <label class="color-chip ${first ? 'selected' : ''}">
                                        <input type="radio" name="color" value="${fn:trim(c)}" ${first ? 'checked' : ''}
                                               onchange="selectColorChip(this)">
                                        ${fn:trim(c)}
                                    </label>
                                    <c:set var="first" value="false" />
                                </c:if>
                            </c:forEach>
                        </div>
                    </div>
                </c:if>

                <input type="hidden" name="action" value="add">
                <input type="hidden" name="productId" value="${product.id}">
                <div class="pd-buybox">
                    <div class="qty-stepper">
                        <button type="button" onclick="stepQty(-1)">−</button>
                        <input type="number" id="qtyInput" name="quantity" value="1" min="1" max="${product.quantity}" readonly>
                        <button type="button" onclick="stepQty(1)">+</button>
                    </div>
                    <button type="submit" class="btn">Thêm vào giỏ hàng</button>
                </div>
            </form>
            <script>
                function stepQty(delta) {
                    var input = document.getElementById('qtyInput');
                    var max = parseInt(input.max, 10);
                    var val = parseInt(input.value, 10) + delta;
                    if (val < 1) val = 1;
                    if (val > max) val = max;
                    input.value = val;
                }
                function selectColorChip(radio) {
                    document.querySelectorAll('.color-chip').forEach(function (chip) {
                        chip.classList.remove('selected');
                    });
                    radio.closest('.color-chip').classList.add('selected');
                }
            </script>
        </c:if>
        <c:if test="${product.quantity <= 0}">
            <p style="color:#D64545; font-weight:600;">Sản phẩm tạm hết hàng, vui lòng quay lại sau.</p>
        </c:if>
    </div>
</div>

<!-- Tab thong tin: Mo ta chi tiet / Chinh sach bao hanh -->
<div class="pd-tabs">
    <div class="pd-tab-buttons">
        <button type="button" class="pd-tab-btn active" onclick="showTab('desc', this)">Mô tả chi tiết</button>
        <button type="button" class="pd-tab-btn" onclick="showTab('warranty', this)">Chính sách bảo hành</button>
        <button type="button" class="pd-tab-btn" onclick="showTab('shipping', this)">Vận chuyển & đổi trả</button>
    </div>

    <div id="tab-desc" class="pd-tab-panel">
        <c:choose>
            <c:when test="${not empty product.description}">
                <c:forEach var="para" items="${fn:split(product.description, newlineChar)}">
                    <c:if test="${not empty fn:trim(para)}">
                        <p>${para}</p>
                    </c:if>
                </c:forEach>
            </c:when>
            <c:otherwise>
                <p>Sản phẩm chưa có mô tả chi tiết.</p>
            </c:otherwise>
        </c:choose>
    </div>

    <div id="tab-warranty" class="pd-tab-panel" style="display:none;">
        <p>Sản phẩm được bảo hành chính hãng <b>12 tháng</b> tại các trung tâm bảo hành ủy quyền trên toàn quốc.</p>
        <ul class="policy-list">
            <li>1 đổi 1 trong 7 ngày đầu nếu lỗi do nhà sản xuất</li>
            <li>Hỗ trợ kiểm tra, tra cứu bảo hành trực tuyến qua tài khoản MYPHONE</li>
            <li>Miễn phí kiểm tra, tư vấn kỹ thuật trong suốt thời gian bảo hành</li>
        </ul>
    </div>

    <div id="tab-shipping" class="pd-tab-panel" style="display:none;">
        <ul class="policy-list">
            <li>Giao hàng nhanh trong 2 giờ tại nội thành, các khu vực khác 1–3 ngày làm việc</li>
            <li>Miễn phí vận chuyển cho mọi đơn hàng</li>
            <li>Đổi trả miễn phí trong 7 ngày nếu sản phẩm lỗi do nhà sản xuất, còn nguyên hộp và phụ kiện</li>
            <li>Hỗ trợ thanh toán khi nhận hàng (COD) hoặc chuyển khoản trước, quét mã QR nhanh chóng</li>
        </ul>
    </div>
</div>

<script>
    function showTab(name, btn) {
        document.querySelectorAll('.pd-tab-panel').forEach(function (el) { el.style.display = 'none'; });
        document.getElementById('tab-' + name).style.display = 'block';
        document.querySelectorAll('.pd-tab-btn').forEach(function (el) { el.classList.remove('active'); });
        btn.classList.add('active');
    }
</script>

<div class="trust-bar">
    <div class="trust-item">
        <div class="icon">✓</div>
        <div><h4>Hàng chính hãng</h4><p>Đầy đủ tem, phiếu bảo hành từ nhà sản xuất</p></div>
    </div>
    <div class="trust-item">
        <div class="icon">↺</div>
        <div><h4>Đổi trả 7 ngày</h4><p>Đổi trả miễn phí nếu lỗi do nhà sản xuất</p></div>
    </div>
    <div class="trust-item">
        <div class="icon">⚡</div>
        <div><h4>Giao nhanh 2 giờ</h4><p>Nội thành, áp dụng cho đơn đặt trước 17h</p></div>
    </div>
</div>

<jsp:include page="footer.jsp" />
