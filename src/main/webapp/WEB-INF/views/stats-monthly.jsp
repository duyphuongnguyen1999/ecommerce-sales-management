<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thống Kê Theo Tháng</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <jsp:include page="/WEB-INF/includes/header.jsp" />
    
    <div class="container main-content">
        <h1 class="page-title">🗓️ Thống Kê Doanh Thu Theo Tháng</h1>
        
        <div class="filter-section">
            <form action="${pageContext.request.contextPath}/stats" method="get" class="month-filter-form">
                <input type="hidden" name="action" value="monthly">
                
                <div class="form-row">
                    <div class="form-group">
                        <label for="month">Chọn tháng:</label>
                        <select id="month" name="month" class="form-control">
                            <c:forEach var="i" begin="1" end="12">
                                <option value="${i}" ${i == month ? 'selected' : ''}>
                                    Tháng ${i}
                                </option>
                            </c:forEach>
                        </select>
                    </div>
                    
                    <div class="form-group">
                        <label for="year">Chọn năm:</label>
                        <select id="year" name="year" class="form-control">
                            <c:forEach var="y" begin="2020" end="2025">
                                <option value="${y}" ${y == year ? 'selected' : ''}>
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
                    <span class="stat-label">Tháng ${month}/${year}</span>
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
                <p>⚠️ Chưa có sản phẩm nào được bán trong tháng này.</p>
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