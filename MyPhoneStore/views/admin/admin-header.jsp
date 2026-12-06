<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>MYPHONE — Trang quản trị</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<div class="navbar">
    <a class="brand" href="${pageContext.request.contextPath}/admin/dashboard">MY<span>PHONE</span> <span style="color:#8B8FA8; font-weight:500; font-size:14px;">admin</span></a>
    <div class="nav-links">
        <a href="${pageContext.request.contextPath}/admin/dashboard">Thống kê</a>
    <a href="${pageContext.request.contextPath}/admin/products">Quản lý sản phẩm</a>
        <a href="${pageContext.request.contextPath}/admin/orders">Quản lý đơn hàng</a>
        <a href="${pageContext.request.contextPath}/products">Xem trang bán hàng</a>
        <a href="${pageContext.request.contextPath}/logout" class="nav-pill">Đăng xuất</a>
    </div>
</div>
<div class="container">
