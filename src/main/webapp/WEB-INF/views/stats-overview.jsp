<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tổng Quan Thống Kê</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <jsp:include page="/WEB-INF/includes/header.jsp" />
    
    <div class="container main-content">
        <h1 class="page-title">📊 Tổng Quan Thống Kê</h1>
        
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-icon">✅</div>
                <div class="stat-content">
                    <h3>Đã Bán</h3>
                    <p class="stat-number">${stats.totalSold}</p>
                </div>
            </div>
            
            <div class="stat-card">
                <div class="stat-icon">📦</div>
                <div class="stat-content">
                    <h3>Còn Trong Kho</h3>
                    <p class="stat-number">${stats.totalInStock}</p>
                </div>
            </div>
            
            <div class="stat-card success">
                <div class="stat-icon">💰</div>
                <div class="stat-content">
                    <h3>Tổng Doanh Thu</h3>
                    <p class="stat-number">
                        <fmt:formatNumber value="${stats.totalRevenue}" pattern="#,###" /> đ
                    </p>
                </div>
            </div>
            
            <div class="stat-card warning">
                <div class="stat-icon">📈</div>
                <div class="stat-content">
                    <h3>Tổng Lợi Nhuận</h3>
                    <p class="stat-number">
                        <fmt:formatNumber value="${stats.totalProfit}" pattern="#,###" /> đ
                    </p>
                </div>
            </div>
        </div>
        
        <div class="action-links">
            <h2>📋 Xem Chi Tiết</h2>
            <div class="link-grid">
                <a href="${pageContext.request.contextPath}/stats?action=daily" class="link-card">
                    <span class="link-icon">📆</span>
                    <h3>Thống Kê Theo Ngày</h3>
                    <p>Xem doanh thu chi tiết theo từng ngày</p>
                </a>
                
                <a href="${pageContext.request.contextPath}/stats?action=weekly" class="link-card">
                    <span class="link-icon">📅</span>
                    <h3>Thống Kê Theo Tuần</h3>
                    <p>Xem doanh thu chi tiết theo tuần</p>
                </a>
                
                <a href="${pageContext.request.contextPath}/stats?action=monthly" class="link-card">
                    <span class="link-icon">🗓️</span>
                    <h3>Thống Kê Theo Tháng</h3>
                    <p>Xem doanh thu chi tiết theo tháng</p>
                </a>
                
                <a href="${pageContext.request.contextPath}/stats?action=yearly" class="link-card">
                    <span class="link-icon">📊</span>
                    <h3>Thống Kê Theo Năm</h3>
                    <p>Xem doanh thu chi tiết theo năm với biểu đồ</p>
                </a>
            </div>
        </div>
        
        <div class="back-link">
            <a href="${pageContext.request.contextPath}/dashboard" class="btn btn-secondary">
                ⬅️ Quay Lại Dashboard
            </a>
        </div>
    </div>
    
    <jsp:include page="/WEB-INF/includes/footer.jsp" />
</body>
</html>