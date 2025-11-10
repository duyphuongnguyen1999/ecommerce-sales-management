<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thống Kê Doanh Thu Theo Năm</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<jsp:include page="/WEB-INF/includes/header.jsp" />

<div class="container main-content">
    <h1 class="page-title">📆 Thống Kê Doanh Thu Theo Năm</h1>

    <!-- Bộ lọc năm -->
    <div class="filter-section">
        <form action="${pageContext.request.contextPath}/stats" method="get" class="year-filter-form">
            <input type="hidden" name="action" value="yearly"/>

            <div class="form-row">
                <div class="form-group">
                    <label for="year">Chọn năm:</label>
                    <select id="year" name="year" class="form-control">
                        <c:forEach var="y" begin="2020" end="2030">
                            <option value="${y}" <c:if test="${y == year}">selected</c:if>>
                                Năm ${y}
                            </option>
                        </c:forEach>
                    </select>
                </div>

                <div class="form-group">
                    <label>&nbsp;</label>
                    <button type="submit" class="btn btn-primary">🔍 Xem</button>
                </div>
            </div>
        </form>
    </div>

    <!-- Cards tổng quan năm -->
    <div class="stats-grid">
        <div class="stat-card">
            <div class="stat-icon">📦</div>
            <div class="stat-content">
                <h3>Tổng Sản Phẩm Đã Bán</h3>
                <p class="stat-number">
                    <fmt:formatNumber value="${yearlyStats.count}" pattern="#,###"/>
                </p>
                <span class="stat-label">Năm ${year}</span>
            </div>
        </div>

        <div class="stat-card success">
            <div class="stat-icon">💰</div>
            <div class="stat-content">
                <h3>Tổng Doanh Thu</h3>
                <p class="stat-number">
                    <fmt:formatNumber value="${yearlyStats.totalRevenue}" pattern="#,###"/> đ
                </p>
                <span class="stat-label">Năm ${year}</span>
            </div>
        </div>

        <div class="stat-card warning">
            <div class="stat-icon">📈</div>
            <div class="stat-content">
                <h3>Tổng Lợi Nhuận</h3>
                <p class="stat-number">
                    <fmt:formatNumber value="${yearlyStats.totalProfit}" pattern="#,###"/> đ
                </p>
                <span class="stat-label">Năm ${year}</span>
            </div>
        </div>
    </div>

    <h2 class="section-title">📈 Doanh Thu Theo Tháng</h2>

    <table class="stats-table">
        <thead>
        <tr>
            <th>Tháng</th>
            <th>Sản Phẩm Đã Bán</th>
            <th>Doanh Thu</th>
            <th>Lợi Nhuận</th>
        </tr>
        </thead>
        <tbody>
        <c:choose>
            <c:when test="${not empty monthlyChart}">
                <c:forEach var="row" items="${monthlyChart}">
                    <tr>
                        <td><strong>Tháng ${row.month}</strong></td>
                        <td><fmt:formatNumber value="${row.productsSold}" pattern="#,###"/></td>
                        <td class="revenue">
                            <fmt:formatNumber value="${row.totalRevenue}" pattern="#,###"/> đ
                        </td>
                        <td class="profit">
                            <fmt:formatNumber value="${row.totalProfit}" pattern="#,###"/> đ
                        </td>
                    </tr>
                </c:forEach>
            </c:when>
            <c:otherwise>
                <tr>
                    <td colspan="4" style="text-align:center;">
                        ⚠️ Không có dữ liệu thống kê cho năm ${year}.
                    </td>
                </tr>
            </c:otherwise>
        </c:choose>
        </tbody>
    </table>

    <c:if test="${empty monthlyChart}">
        <div class="info-box">
            <p>💡 Gợi ý: Dữ liệu sẽ xuất hiện khi có sản phẩm <code>sold</code> với <code>sale_date</code>.
                Hãy tạo vài giao dịch mẫu để kiểm tra.</p>
        </div>
    </c:if>

    <div class="back-link">
        <a href="${pageContext.request.contextPath}/stats?action=overview" class="btn btn-secondary">
            ⬅️ Quay Lại Tổng Quan
        </a>
    </div>
</div>

<jsp:include page="/WEB-INF/includes/footer.jsp" />
</body>
</html>
