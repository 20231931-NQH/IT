<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<footer class="site-footer">
    <div class="footer-grid">

        <!-- Thông tin cửa hàng -->
        <div>
            <h4>Địa chỉ cửa hàng</h4>

            <p>
                <b>Hà Nội</b><br>
                120 Nguyễn Trãi, Q. Thanh Xuân<br>
                SĐT: 1900 6868
            </p>

            <p>
                <b>Đà Nẵng</b><br>
                97 Hàm Nghi, Q. Thanh Khê<br>
                SĐT: 0961 239 797
            </p>

            <p>
                <b>TP. Hồ Chí Minh</b><br>
                602 Lê Hồng Phong, Q.10<br>
                SĐT: 0969 520 520
            </p>
        </div>

        <!-- Chính sách -->
        <div>
            <h4>Quy định - Chính sách</h4>

            <a href="#">Chính sách bảo hành</a>
            <a href="#">Chính sách đổi trả hàng</a>
            <a href="#">Chính sách bảo mật thông tin</a>
            <a href="#">Hướng dẫn thanh toán</a>
            <a href="#">Hướng dẫn mua hàng online</a>
        </div>

        <!-- Hỗ trợ -->
        <div>
            <h4>Hỗ trợ khách hàng</h4>

            <a href="${pageContext.request.contextPath}/order-history">
                Tra cứu đơn hàng
            </a>

            <a href="#">Câu hỏi thường gặp</a>
            <a href="#">Liên hệ hợp tác</a>
            <a href="#">Tuyển dụng</a>
        </div>

        <!-- Kết nối -->
        <div>
            <h4>Kết nối với chúng tôi</h4>

            <a href="#">Facebook</a>
            <a href="#">Youtube</a>
            <a href="#">Zalo OA</a>
            <a href="#">TikTok</a>

            <form class="newsletter" onsubmit="return false;">
                <input type="email" placeholder="Email của bạn">
                <button type="submit">Đăng ký</button>
            </form>
        </div>

    </div>

    <div class="footer-bottom">
        © 2026 MYPHONE Store - Bài tập lớn Công nghệ Java
        (Servlet + NetBeans)
    </div>
</footer>

</body>
</html>