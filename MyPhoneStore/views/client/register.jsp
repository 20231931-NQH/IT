<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="header.jsp" />

<div class="form-box">
    <h2>Đăng ký tài khoản</h2>
    <c:if test="${not empty error}"><div class="error-msg">${error}</div></c:if>

    <form action="${pageContext.request.contextPath}/register" method="post">
        <div class="form-group">
            <label>Tên đăng nhập</label>
            <input type="text" name="username" required>
        </div>
        <div class="form-group">
            <label>Mật khẩu (tối thiểu 6 ký tự)</label>
            <input type="password" name="password" required minlength="6">
        </div>
        <div class="form-group">
            <label>Xác nhận mật khẩu</label>
            <input type="password" name="confirmPassword" required minlength="6">
        </div>
        <div class="form-group">
            <label>Họ và tên</label>
            <input type="text" name="fullName" required>
        </div>
        <div class="form-group">
            <label>Email</label>
            <input type="email" name="email" required>
        </div>
        <div class="form-group">
            <label>Số điện thoại</label>
            <input type="text" name="phone">
        </div>
        <div class="form-group">
            <label>Địa chỉ</label>
            <input type="text" name="address">
        </div>
        <button type="submit" class="btn" style="width:100%;">Đăng ký</button>
    </form>
    <p style="text-align:center; margin-top:15px;">
        Đã có tài khoản? <a href="${pageContext.request.contextPath}/login">Đăng nhập</a>
    </p>
</div>

<jsp:include page="footer.jsp" />
