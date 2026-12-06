<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="header.jsp" />

<div class="form-box">
    <h2>Đặt lại mật khẩu</h2>
    <p style="color:var(--text-mute); font-size:13.5px; text-align:center; margin-top:-10px; margin-bottom:20px;">
        Tài khoản: <b>${username}</b>
    </p>
    <c:if test="${not empty error}"><div class="error-msg">${error}</div></c:if>

    <form action="${pageContext.request.contextPath}/reset-password" method="post">
        <div class="form-group">
            <label>Mật khẩu mới (tối thiểu 6 ký tự)</label>
            <input type="password" name="newPassword" required minlength="6" autofocus>
        </div>
        <div class="form-group">
            <label>Xác nhận mật khẩu mới</label>
            <input type="password" name="confirmPassword" required minlength="6">
        </div>
        <button type="submit" class="btn" style="width:100%;">Đặt lại mật khẩu</button>
    </form>
</div>

<jsp:include page="footer.jsp" />
