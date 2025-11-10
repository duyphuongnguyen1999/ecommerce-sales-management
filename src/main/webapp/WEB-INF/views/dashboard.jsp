<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - E-Commerce Sales Management</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <jsp:include page="/WEB-INF/includes/header.jsp" />
    
    <div class="container main-content">
        <h1 class="page-title">📊 Dashboard</h1>
        
        <!-- Thống kê tổng quan -->
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-icon">✅</div>
                <div class="stat-content">
                    <h3>Đã Bán</h3>
                    <p class="stat-number">
                        <span class="num">
                            <fmt:formatNumber value="${stats.totalSold}" pattern="#,###"/>
                        </span>
                    </p>
                </div>
            </div>

            <div class="stat-card">
                <div class="stat-icon">📦</div>
                <div class="stat-content">
                    <h3>Còn Trong Kho</h3>
                    <p class="stat-number">
                        <span class="num">
                            <fmt:formatNumber value="${stats.totalInStock}" pattern="#,###"/>
                        </span>
                    </p>
                </div>
            </div>

            <div class="stat-card success">
                <div class="stat-icon">💰</div>
                <div class="stat-content">
                    <h3>Tổng Doanh Thu</h3>
                    <p class="stat-number">
                        <span class="num">
                            <fmt:formatNumber value="${stats.totalRevenue}" pattern="#,###"/>
                        </span>
                        <span class="unit">đ</span>
                    </p>
                </div>
            </div>

            <div class="stat-card warning">
                <div class="stat-icon">📈</div>
                <div class="stat-content">
                    <h3>Tổng Lợi Nhuận</h3>
                    <p class="stat-number">
                        <span class="num">
                            <fmt:formatNumber value="${stats.totalProfit}" pattern="#,###"/>
                        </span>
                        <span class="unit">đ</span>
                    </p>
                </div>
            </div>
        </div>

        
        <!-- Quick Actions -->
        <div class="quick-actions">
            <h2>⚡ Thao Tác Nhanh</h2>
            <div class="action-buttons">
                <a href="${pageContext.request.contextPath}/products?action=new" class="btn btn-primary">
                    ➕ Thêm Sản Phẩm Mới
                </a>
                <a href="${pageContext.request.contextPath}/products?action=list" class="btn btn-secondary">
                    📋 Danh Sách Sản Phẩm
                </a>
                <a href="${pageContext.request.contextPath}/stats?action=topProducts" class="btn btn-success">
                    🔥 Sản Phẩm Bán Chạy
                </a>
                <a href="${pageContext.request.contextPath}/stats?action=fastest" class="btn btn-info">
                    ⚡ Sản Phẩm Bán Nhanh
                </a>
            </div>
        </div>
        
        <!-- Thống kê theo thời gian -->
        <div class="time-stats">
            <h2>📅 Thống Kê Theo Thời Gian</h2>
            <div class="time-stats-grid">
                <a href="${pageContext.request.contextPath}/stats?action=daily" class="time-stat-card">
                    <div class="time-icon">📆</div>
                    <h3>Theo Ngày</h3>
                    <p>Xem doanh thu hôm nay</p>
                </a>
                
                <a href="${pageContext.request.contextPath}/stats?action=weekly" class="time-stat-card">
                    <div class="time-icon">📅</div>
                    <h3>Theo Tuần</h3>
                    <p>Xem doanh thu tuần này</p>
                </a>
                
                <a href="${pageContext.request.contextPath}/stats?action=monthly" class="time-stat-card">
                    <div class="time-icon">🗓️</div>
                    <h3>Theo Tháng</h3>
                    <p>Xem doanh thu tháng này</p>
                </a>
                
                <a href="${pageContext.request.contextPath}/stats?action=yearly" class="time-stat-card">
                    <div class="time-icon">📊</div>
                    <h3>Theo Năm</h3>
                    <p>Xem doanh thu năm ${currentYear}</p>
                </a>
            </div>
        </div>
    </div>
    
    <jsp:include page="/WEB-INF/includes/footer.jsp" />
</body>
</html>