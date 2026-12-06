<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="header.jsp" />

<div class="form-box">
    <h2>Quên mật khẩu</h2>
    <p style="color:var(--text-mute); font-size:13.5px; text-align:center; margin-top:-10px; margin-bottom:20px;">
        Nhập tên đăng nhập và email đã đăng ký để xác minh tài khoản.
    </p>
    <c:if test="${not empty error}"><div class="error-msg">${error}</div></c:if>

    <form action="${pageContext.request.contextPath}/forgot-password" method="post">
        <div class="form-group">
            <label>Tên đăng nhập</label>
            <input type="text" name="username" required autofocus>
        </div>
        <div class="form-group">
            <label>Email đã đăng ký</label>
            <input type="email" name="email" required>
        </div>
        <button type="submit" class="btn" style="width:100%;">Xác minh</button>
    </form>
    <p style="text-align:center; margin-top:15px;">
        <a href="${pageContext.request.contextPath}/login">← Quay lại đăng nhập</a>
    </p>
</div>

<jsp:include page="footer.jsp" />
