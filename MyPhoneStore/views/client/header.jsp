<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MYPHONE — Cửa hàng điện thoại di động</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>

<!-- ===== Thanh tren cung ===== -->
<div class="topbar">
    <div class="topbar-inner">
        <span>Hệ thống cửa hàng: Hà Nội · Đà Nẵng · TP. Hồ Chí Minh</span>
        <div class="topbar-links">
            <a href="#">Tin tức</a>
            <a href="#">Tra cứu bảo hành</a>
            <c:choose>
                <c:when test="${not empty sessionScope.user}">
                    <a href="${pageContext.request.contextPath}/order-history">Đơn hàng của tôi</a>
                    <c:if test="${sessionScope.user.role == 'ADMIN'}">
                        <a href="${pageContext.request.contextPath}/admin/products">Trang quản trị</a>
                    </c:if>
                    <span>Xin chào, ${sessionScope.user.fullName}</span>
                    <a href="${pageContext.request.contextPath}/logout">Đăng xuất</a>
                </c:when>
                <c:otherwise>
                    <a href="${pageContext.request.contextPath}/login">Đăng nhập</a>
                    <a href="${pageContext.request.contextPath}/register">Đăng ký</a>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</div>

<!-- ===== Header chinh: logo + tim kiem + hotline + gio hang ===== -->
<div class="main-header">
    <div class="main-header-inner">
        <a class="brand" href="${pageContext.request.contextPath}/products">MY<span>PHONE</span></a>

        <form class="header-search" action="${pageContext.request.contextPath}/products" method="get">
            <input type="text" name="keyword" placeholder="Bạn cần tìm điện thoại gì?">
            <button type="submit" aria-label="Tìm kiếm">🔍</button>
        </form>

        <div class="header-right">
            <div class="hotline">
                <span class="hotline-label">Hotline mua hàng</span>
                <span class="hotline-number">1900 6868</span>
            </div>
            <a class="nav-cart" href="${pageContext.request.contextPath}/cart">
                🛒 Giỏ hàng
                <c:if test="${not empty sessionScope.cart}">
                    <span class="cart-count">${sessionScope.cart.size()}</span>
                </c:if>
            </a>
        </div>
    </div>
</div>

<!-- ===== Thanh danh muc (do) ===== -->
<div class="category-bar">
    <div class="category-bar-inner">
        <a href="${pageContext.request.contextPath}/products" class="cat-all">☰ Tất cả sản phẩm</a>
        <c:forEach var="b" items="${applicationScope.allBrands}">
            <a href="${pageContext.request.contextPath}/products?brandId=${b.id}">${b.name}</a>
        </c:forEach>
        <c:forEach var="cat" items="${applicationScope.allCategories}">
            <a href="${pageContext.request.contextPath}/products?categoryId=${cat.id}">${cat.name}</a>
        </c:forEach>
    </div>
</div>

<div class="container">