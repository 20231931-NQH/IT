<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="header.jsp" />

<div class="form-box">
    <h2>Đăng nhập</h2>
    <c:if test="${not empty error}"><div class="error-msg">${error}</div></c:if>
    <c:if test="${not empty message}"><div class="success-msg">${message}</div></c:if>

    <form action="${pageContext.request.contextPath}/login" method="post">
        <div class="form-group">
            <label>Tên đăng nhập</label>
            <input type="text" name="username" required autofocus>
        </div>
        <div class="form-group">
            <label>Mật khẩu</label>
            <input type="password" name="password" required>
        </div>
        <div class="forgot-link">
            <a href="${pageContext.request.contextPath}/forgot-password">Quên mật khẩu?</a>
        </div>
        <button type="submit" class="btn" style="width:100%;">Đăng nhập</button>
    </form>
    <p style="text-align:center; margin-top:15px;">
        Chưa có tài khoản? <a href="${pageContext.request.contextPath}/register">Đăng ký ngay</a>
    </p>
    <p style="text-align:center; color:#888; font-size:13px;">
        Tài khoản admin mẫu: <b>admin / 123456</b><br>
        Tài khoản khách mẫu: <b>khach1 / 123456</b>
    </p>
</div>

<jsp:include page="footer.jsp" />
