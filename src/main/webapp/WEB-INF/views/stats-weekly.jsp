<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thống Kê Doanh Thu Theo Tuần</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <jsp:include page="/WEB-INF/includes/header.jsp" />

    <div class="container main-content">
        <h1 class="page-title">📅 Thống Kê Doanh Thu Theo Tuần</h1>

        <!-- Bộ lọc tuần và năm -->
        <div class="filter-section">
            <form action="${pageContext.request.contextPath}/stats" method="get" class="week-filter-form">
                <input type="hidden" name="action" value="weekly">

                <div class="form-row">
                    <!-- Tuần -->
                    <div class="form-group">
                        <label for="week">Chọn tuần:</label>
                        <select id="week" name="week" class="form-control">
                            <c:forEach var="i" begin="1" end="53">
                                <option value="${i}" <c:if test="${i == week}">selected</c:if>>
                                    Tuần ${i}
                                </option>
                            </c:forEach>
                        </select>
                    </div>

                    <!-- Năm -->
                    <div class="form-group">
                        <label for="year">Chọn năm:</label>
                        <select id="year" name="year" class="form-control">
                            <c:forEach var="y" begin="2020" end="2025">
                                <option value="${y}" <c:if test="${y == year}">selected</c:if>>
                                    Năm ${y}
                                </option>
                            </c:forEach>
                        </select>
                    </div>

                    <!-- Nút xem -->
                    <div class="form-group">
                        <label>&nbsp;</label>
                        <button type="submit" class="btn btn-primary">🔍 Xem</button>
                    </div>
                </div>
            </form>
        </div>

        <!-- Thống kê doanh thu -->
        <div class="stats-grid">
            <!-- Sản phẩm đã bán -->
            <div class="stat-card">
                <div class="stat-icon">📦</div>
                <div class="stat-content">
                    <h3>Sản Phẩm Đã Bán</h3>
                    <p class="stat-number">
                        <fmt:formatNumber value="${stats.count}" pattern="#,###" />
                    </p>
                    <span class="stat-label">sản phẩm</span>
                </div>
            </div>

            <!-- Doanh thu -->
            <div class="stat-card success">
                <div class="stat-icon">💰</div>
                <div class="stat-content">
                    <h3>Doanh Thu</h3>
                    <p class="stat-number">
                        <fmt:formatNumber value="${stats.revenue}" pattern="#,###" /> đ
                    </p>
                    <span class="stat-label">Tuần ${week}/${year}</span>
                </div>
            </div>

            <!-- Lợi nhuận -->
            <div class="stat-card warning">
                <div class="stat-icon">📈</div>
                <div class="stat-content">
                    <h3>Lợi Nhuận</h3>
                    <p class="stat-number">
                        <fmt:formatNumber value="${stats.profit}" pattern="#,###" /> đ
                    </p>
                    <span class="stat-label">chênh lệch giá</span>
                </div>
            </div>
        </div>

        <!-- Trường hợp không có dữ liệu -->
        <c:if test="${stats.count == 0}">
            <div class="info-box">
                <p>⚠️ Chưa có sản phẩm nào được bán trong tuần này.</p>
            </div>
        </c:if>

        <!-- Thông tin bổ sung -->
        <div class="info-box">
            <h3>💡 Thông Tin</h3>
            <p>Tuần được tính theo chuẩn <strong>ISO 8601</strong> (Tuần bắt đầu từ Thứ 2).</p>
            <p>Tuần 1 là tuần đầu tiên có ít nhất 4 ngày trong năm mới.</p>
        </div>

        <!-- Quay lại -->
        <div class="back-link">
            <a href="${pageContext.request.contextPath}/stats?action=overview" class="btn btn-secondary">
                ⬅️ Quay Lại Tổng Quan
            </a>
        </div>
    </div>

    <jsp:include page="/WEB-INF/includes/footer.jsp" />
</body>
</html>
