<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="admin-header.jsp" />

<h2>Bảng điều khiển thống kê</h2>

<!-- ================= THE THONG KE TONG QUAN (luon la so that, khong doi theo tim kiem) ================= -->
<div class="stat-cards">
    <div class="stat-card">
        <div class="stat-icon" style="background:#FFEAEE; color:var(--primary);">💰</div>
        <div>
            <div class="stat-value"><fmt:formatNumber value="${totalRevenue}" pattern="#,###"/> đ</div>
            <div class="stat-label">Tổng doanh thu (toàn thời gian)</div>
        </div>
    </div>
    <div class="stat-card">
        <div class="stat-icon" style="background:#EAF2FF; color:#2F80ED;">📦</div>
        <div>
            <div class="stat-value">${totalOrders}</div>
            <div class="stat-label">Tổng số đơn hàng</div>
        </div>
    </div>
    <div class="stat-card">
        <div class="stat-icon" style="background:#F3E8FF; color:#7C3AED;">👤</div>
        <div>
            <div class="stat-value">${totalCustomers}</div>
            <div class="stat-label">Tổng số khách hàng</div>
        </div>
    </div>
    <div class="stat-card">
        <div class="stat-icon" style="background:#EAFBEF; color:#2FA968;">📈</div>
        <div>
            <div class="stat-value"><fmt:formatNumber value="${todayRevenue}" pattern="#,###"/> đ</div>
            <div class="stat-label">Doanh thu hôm nay (${todayOrders} đơn)</div>
        </div>
    </div>
</div>

<c:if test="${hasMultipleYears}">
<div class="stat-cards" style="margin-top:14px;">
    <div class="stat-card">
        <div class="stat-icon" style="background:#EAFBEF; color:#2FA968;">🏆</div>
        <div>
            <div class="stat-value">Năm ${bestYear}</div>
            <div class="stat-label">Năm bán chạy nhất — <fmt:formatNumber value="${bestYearRevenue}" pattern="#,###"/> đ</div>
        </div>
    </div>
    <div class="stat-card">
        <div class="stat-icon" style="background:#FFF1F0; color:#D64545;">📉</div>
        <div>
            <div class="stat-value">Năm ${worstYear}</div>
            <div class="stat-label">Năm bán ít nhất — <fmt:formatNumber value="${worstYearRevenue}" pattern="#,###"/> đ</div>
        </div>
    </div>
</div>
</c:if>

<!-- ============================================================
     KHOI TIM KIEM DOANH THU GOP CHUNG - chi chon 1 NGAY duy nhat,
     he thong tu tra ra doanh thu Ngay / Thang / Quy / Nam chua ngay do.
     ============================================================ -->
<div class="revenue-search-box">
    <div class="revenue-search-header">
        <h3>🔍 Tra cứu doanh thu</h3>
        <form method="get" class="revenue-search-form">
            <label>Chọn 1 ngày bất kỳ:</label>
            <input type="date" name="statDate" value="${selectedDate}" max="${todayDateStr}" onchange="this.form.submit()">
        </form>
    </div>
    <p class="revenue-search-hint">
        Chọn 1 ngày — hệ thống tự động hiện doanh thu của đúng ngày đó, cả tháng, cả quý và cả năm chứa ngày đó, không cần tìm từng mục riêng lẻ.
    </p>

    <div class="revenue-result-grid">
        <div class="revenue-result-item">
            <span class="revenue-result-label">Ngày ${selectedDate}</span>
            <span class="revenue-result-value"><fmt:formatNumber value="${dayRevenue}" pattern="#,###"/> đ</span>
            <span class="revenue-result-sub">${dayOrderCount} đơn hàng</span>
        </div>
        <div class="revenue-result-item">
            <span class="revenue-result-label">Tháng ${selectedMonth}/${selectedYear}</span>
            <span class="revenue-result-value"><fmt:formatNumber value="${monthRevenue}" pattern="#,###"/> đ</span>
            <span class="revenue-result-sub">${monthOrderCount} đơn hàng</span>
        </div>
        <div class="revenue-result-item">
            <span class="revenue-result-label">Quý ${selectedQuarter}/${selectedYear}</span>
            <span class="revenue-result-value"><fmt:formatNumber value="${quarterRevenue}" pattern="#,###"/> đ</span>
            <span class="revenue-result-sub">${quarterOrderCount} đơn hàng</span>
        </div>
        <div class="revenue-result-item">
            <span class="revenue-result-label">Năm ${selectedYear}</span>
            <span class="revenue-result-value"><fmt:formatNumber value="${yearRevenue}" pattern="#,###"/> đ</span>
            <span class="revenue-result-sub">${yearOrderCount} đơn hàng</span>
        </div>
    </div>

    <!-- ===== So sanh doanh thu thang duoc chon vs thang lien truoc ===== -->
    <div class="month-compare">
        <div class="month-compare-header">
            <span class="month-compare-title">📊 So sánh doanh thu giữa 2 tháng bất kỳ:</span>
        </div>
        <form method="get" class="month-compare-form-grid">
            <input type="hidden" name="statDate" value="${selectedDate}">

            <div class="compare-side">
                <label>Tháng thứ nhất</label>
                <div class="compare-side-selects">
                    <select name="compareMonthA" onchange="this.form.submit()">
                        <c:forEach begin="1" end="12" var="m">
                            <option value="${m}" ${m == compareMonthA ? 'selected' : ''}>Tháng ${m}</option>
                        </c:forEach>
                    </select>
                    <select name="compareYearA" onchange="this.form.submit()">
                        <c:forEach var="y" items="${compareYearOptions}">
                            <option value="${y}" ${y == compareYearA ? 'selected' : ''}>${y}</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="compare-side-value"><fmt:formatNumber value="${revenueA}" pattern="#,###"/> đ</div>
            </div>

            <div class="compare-vs">VS</div>

            <div class="compare-side">
                <label>Tháng thứ hai</label>
                <div class="compare-side-selects">
                    <select name="compareMonthB" onchange="this.form.submit()">
                        <c:forEach begin="1" end="12" var="m">
                            <option value="${m}" ${m == compareMonthB ? 'selected' : ''}>Tháng ${m}</option>
                        </c:forEach>
                    </select>
                    <select name="compareYearB" onchange="this.form.submit()">
                        <c:forEach var="y" items="${compareYearOptions}">
                            <option value="${y}" ${y == compareYearB ? 'selected' : ''}>${y}</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="compare-side-value"><fmt:formatNumber value="${revenueB}" pattern="#,###"/> đ</div>
            </div>
        </form>

        <div class="month-compare-text">
            <c:choose>
                <c:when test="${not empty monthChangePercent}">
                    Tháng ${compareMonthB}/${compareYearB} so với tháng ${compareMonthA}/${compareYearA}:
                    <span class="${monthChangeUp ? 'trend-up' : 'trend-down'}">
                        ${monthChangeUp ? '▲' : '▼'} <fmt:formatNumber value="${monthChangePercent}" pattern="#,##0.0"/>%
                        ${monthChangeUp ? 'tăng trưởng' : 'giảm sút'}
                    </span>
                </c:when>
                <c:otherwise>
                    <span class="trend-neutral">Chưa đủ dữ liệu để so sánh (cả 2 tháng đều chưa có doanh thu)</span>
                </c:otherwise>
            </c:choose>
        </div>
        <canvas id="compareChart" height="70"></canvas>
    </div>

    <!-- ===== Cac bieu do chi tiet, TAT CA deu tu dong bam theo ngay da chon o tren ===== -->
    <div class="chart-grid" style="margin-top:18px;">
        <div class="chart-box" style="margin-top:0;">
            <h4>Doanh thu theo giờ — ngày ${selectedDate}</h4>
            <c:choose>
                <c:when test="${hasHourData}"><canvas id="hourChart" height="180"></canvas></c:when>
                <c:otherwise><div class="chart-empty">Không có đơn hàng nào trong ngày này.</div></c:otherwise>
            </c:choose>
        </div>
        <div class="chart-box" style="margin-top:0;">
            <h4>Doanh thu theo ngày — tháng ${selectedMonth}/${selectedYear}</h4>
            <c:choose>
                <c:when test="${hasDayData}"><canvas id="dayChart" height="180"></canvas></c:when>
                <c:otherwise><div class="chart-empty">Không có đơn hàng nào trong tháng này.</div></c:otherwise>
            </c:choose>
        </div>
    </div>
    <div class="chart-grid" style="margin-top:18px;">
        <div class="chart-box" style="margin-top:0;">
            <h4>Doanh thu theo tháng — năm ${selectedYear}</h4>
            <c:choose>
                <c:when test="${hasMonthChartData}"><canvas id="monthChart" height="180"></canvas></c:when>
                <c:otherwise><div class="chart-empty">Không có đơn hàng nào trong năm này.</div></c:otherwise>
            </c:choose>
        </div>
        <div class="chart-box" style="margin-top:0;">
            <h4>Doanh thu theo quý — năm ${selectedYear}</h4>
            <c:choose>
                <c:when test="${hasQuarterData}"><canvas id="quarterChart" height="180"></canvas></c:when>
                <c:otherwise><div class="chart-empty">Không có đơn hàng nào trong năm này.</div></c:otherwise>
            </c:choose>
        </div>
    </div>
</div>

<!-- ================= BIEU DO VONG TRON: TOP SAN PHAM BAN CHAY ================= -->
<div class="chart-box">
    <h3>Top sản phẩm bán chạy</h3>
    <c:choose>
        <c:when test="${hasTopProducts}">
            <div class="donut-wrap">
                <canvas id="productChart"></canvas>
                <div class="donut-center">
                    <span class="donut-center-value">${totalUnitsSold}</span>
                    <span class="donut-center-label">sản phẩm<br>đã bán</span>
                </div>
            </div>
            <!-- Chu thich HTML rieng, dat NGOAI donut-wrap - khong dung legend
                 tich hop cua Chart.js nua, vi legend chung canvas voi vong tron
                 se lam Chart.js day vong tron lech khoi tam cua donut-wrap,
                 khien vong tron trang CSS o giua bi sai vi tri. Tach rieng the
                 nay dam bao vong tron luon nam dung giua khung vuong donut-wrap. -->
            <div id="productLegend" class="custom-legend"></div>
        </c:when>
        <c:otherwise>
            <p style="color:var(--text-mute); text-align:center; padding:40px 0;">Chưa có đơn hàng nào để thống kê.</p>
        </c:otherwise>
    </c:choose>
</div>

<script src="https://cdnjs.cloudflare.com/ajax/libs/Chart.js/4.4.1/chart.umd.min.js"></script>
<script>
    const PRIMARY = '#E4002B';
    const ORANGE = '#FF7A00';
    const BLUE = '#2F80ED';
    const PURPLE = '#7C3AED';
    const GREEN = '#2FA968';
    const GREY = '#8B8FA8';

    Chart.defaults.font.family = "'Inter', Arial, sans-serif";
    Chart.defaults.color = '#6E6E76';

    function moneyTicks(v) { return v.toLocaleString('vi-VN'); }

    <c:if test="${hasHourData}">
    new Chart(document.getElementById('hourChart'), {
        type: 'line',
        data: { labels: ${hourLabelsJson}, datasets: [{ label: 'Doanh thu', data: ${hourRevenueJson}, fill: true, backgroundColor: 'rgba(47,169,104,0.12)', borderColor: GREEN, tension: 0.3, pointRadius: 2 }] },
        options: { responsive: true, plugins: { legend: { display: false } }, scales: { y: { beginAtZero: true, ticks: { callback: moneyTicks } } } }
    });
    </c:if>

    <c:if test="${hasDayData}">
    new Chart(document.getElementById('dayChart'), {
        type: 'bar',
        data: { labels: ${dayLabelsJson}, datasets: [{ label: 'Doanh thu', data: ${dayRevenueJson}, backgroundColor: 'rgba(228,0,43,0.65)', borderRadius: 4 }] },
        options: { responsive: true, plugins: { legend: { display: false } }, scales: { y: { beginAtZero: true, ticks: { callback: moneyTicks } } } }
    });
    </c:if>

    <c:if test="${hasMonthChartData}">
    new Chart(document.getElementById('monthChart'), {
        type: 'line',
        data: { labels: ${monthLabelsJson}, datasets: [{ label: 'Doanh thu', data: ${monthRevenueJson}, fill: true, backgroundColor: 'rgba(47,128,237,0.12)', borderColor: BLUE, tension: 0.35, pointRadius: 3 }] },
        options: { responsive: true, plugins: { legend: { display: false } }, scales: { y: { beginAtZero: true, ticks: { callback: moneyTicks } } } }
    });
    </c:if>

    <c:if test="${hasQuarterData}">
    new Chart(document.getElementById('quarterChart'), {
        type: 'bar',
        data: { labels: ${quarterLabelsJson}, datasets: [{ label: 'Doanh thu', data: ${quarterRevenueJson}, backgroundColor: [PRIMARY, ORANGE, BLUE, PURPLE], borderRadius: 6 }] },
        options: { responsive: true, plugins: { legend: { display: false } }, scales: { y: { beginAtZero: true, ticks: { callback: moneyTicks } } } }
    });
    </c:if>

    new Chart(document.getElementById('compareChart'), {
        type: 'bar',
        data: { labels: ${compareLabelsJson}, datasets: [{ label: 'Doanh thu', data: ${compareValuesJson}, backgroundColor: [GREY, PRIMARY], borderRadius: 6, barThickness: 60 }] },
        options: {
            indexAxis: 'y',
            responsive: true,
            plugins: { legend: { display: false } },
            scales: { x: { beginAtZero: true, ticks: { callback: moneyTicks } } }
        }
    });

    <c:if test="${hasTopProducts}">
    (function() {
        const labels = ${productLabelsJson};
        const values = ${productQtyJson};
        const colors = [PRIMARY, ORANGE, BLUE, PURPLE, GREEN, GREY];
        const total = values.reduce(function(sum, v) { return sum + v; }, 0);

        new Chart(document.getElementById('productChart'), {
            type: 'doughnut',
            data: {
                labels: labels,
                datasets: [{ data: values, backgroundColor: colors, borderWidth: 0 }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: true,
                aspectRatio: 1,
                cutout: '72%',
                layout: { padding: 0 },
                plugins: {
                    // TAT legend tich hop: legend chung canvas se day vong tron lech khoi tam.
                    // Chu thich duoc dung rieng bang HTML o duoi (xem #productLegend).
                    legend: { display: false },
                    tooltip: {
                        callbacks: {
                            label: function(ctx) {
                                const percent = total > 0 ? (ctx.parsed * 100 / total).toFixed(1) : '0.0';
                                return ctx.label + ': ' + ctx.parsed + ' sản phẩm (' + percent + '%)';
                            }
                        }
                    }
                }
            }
        });

        // Tu dung chu thich HTML: ten + so luong + % (tinh bang JS thuan, khong loi ky tu)
        const legendBox = document.getElementById('productLegend');
        legendBox.innerHTML = labels.map(function(label, i) {
            const percent = total > 0 ? (values[i] * 100 / total).toFixed(1) : '0.0';
            return '<div class="legend-item">' +
                   '<span class="legend-dot" style="background:' + colors[i] + '"></span>' +
                   '<span class="legend-name">' + label + '</span>' +
                   '<span class="legend-value">' + values[i] + ' (' + percent + '%)</span>' +
                   '</div>';
        }).join('');
    })();
    </c:if>
</script>

<jsp:include page="admin-footer.jsp" />
