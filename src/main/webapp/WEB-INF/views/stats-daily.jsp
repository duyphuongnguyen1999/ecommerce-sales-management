<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thống Kê Theo Ngày</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <jsp:include page="/WEB-INF/includes/header.jsp" />
    
    <div class="container main-content">
        <h1 class="page-title">📆 Thống Kê Doanh Thu Theo Ngày</h1>
        
        <div class="filter-section">
            <form action="${pageContext.request.contextPath}/stats" method="get" class="date-filter-form">
                <input type="hidden" name="action" value="daily">
                <label for="date">Chọn ngày:</label>
                <input type="date" id="date" name="date" value="${date}" class="form-control">
                <button type="submit" class="btn btn-primary">🔍 Xem</button>
            </form>
        </div>
        
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-icon">📦</div>
                <div class="stat-content">
                    <h3>Sản Phẩm Đã Bán</h3>
                    <p class="stat-number">${stats.count}</p>
                    <span class="stat-label">sản phẩm</span>
                </div>
            </div>
            
            <div class="stat-card success">
                <div class="stat-icon">💰</div>
                <div class="stat-content">
                    <h3>Doanh Thu</h3>
                    <p class="stat-number">
                        <fmt:formatNumber value="${stats.revenue}" pattern="#,###" /> đ
                    </p>
                    <span class="stat-label">ngày ${date}</span>
                </div>
            </div>
            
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
        
        <c:if test="${stats.count == 0}">
            <div class="info-box">
                <p>⚠️ Chưa có sản phẩm nào được bán vào ngày này.</p>
            </div>
        </c:if>
        
        <div class="back-link">
            <a href="${pageContext.request.contextPath}/stats?action=overview" class="btn btn-secondary">
                ⬅️ Quay Lại Tổng Quan
            </a>
        </div>
    </div>
    
    <jsp:include page="/WEB-INF/includes/footer.jsp" />
    
    <script>
        // Set ngày mặc định là hôm nay nếu chưa có
        window.addEventListener('load', function() {
            const dateInput = document.getElementById('date');
            if (!dateInput.value) {
                const today = new Date().toISOString().split('T')[0];
                dateInput.value = today;
            }
        });
    </script>
</body>
</html>