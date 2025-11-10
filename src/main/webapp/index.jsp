<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>E-Commerce Sales Management</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="landing-page">
        <header class="hero">
            <div class="container">
                <h1>🛒 Hệ Thống Quản Lý Bán Hàng</h1>
                <p>Giải pháp quản lý hiệu quả cho người bán trên sàn thương mại điện tử</p>
                <div class="cta-buttons">
                    <a href="${pageContext.request.contextPath}/dashboard" class="btn btn-primary">📊 Dashboard</a>
                    <a href="${pageContext.request.contextPath}/products?action=list" class="btn btn-secondary">📦 Quản Lý Sản Phẩm</a>
                    <a href="${pageContext.request.contextPath}/stats?action=overview" class="btn btn-secondary">📈 Thống Kê</a>
                </div>
            </div>
        </header>

        <section class="features">
            <div class="container">
                <h2>Tính Năng Nổi Bật</h2>
                <div class="feature-grid">
                    <div class="feature-card">
                        <div class="feature-icon">📦</div>
                        <h3>Quản Lý Sản Phẩm</h3>
                        <p>Nhập thông tin chi tiết: giá nhập, giá bán, thời gian, nơi nhập hàng</p>
                        <a href="${pageContext.request.contextPath}/products?action=list" class="btn btn-sm btn-primary">Xem Ngay</a>
                    </div>
                    <div class="feature-card">
                        <div class="feature-icon">📊</div>
                        <h3>Thống Kê Doanh Thu</h3>
                        <p>Báo cáo theo ngày, tuần, tháng, năm với biểu đồ trực quan</p>
                        <a href="${pageContext.request.contextPath}/stats?action=overview" class="btn btn-sm btn-primary">Xem Ngay</a>
                    </div>
                    <div class="feature-card">
                        <div class="feature-icon">🔥</div>
                        <h3>Phân Tích Sản Phẩm</h3>
                        <p>Xem sản phẩm bán chạy, bán nhanh, doanh thu cao nhất</p>
                        <a href="${pageContext.request.contextPath}/stats?action=topProducts" class="btn btn-sm btn-primary">Xem Ngay</a>
                    </div>
                    <div class="feature-card">
                        <div class="feature-icon">💰</div>
                        <h3>Tính Lợi Nhuận</h3>
                        <p>Tự động tính toán lợi nhuận và tỷ suất lợi nhuận</p>
                        <a href="${pageContext.request.contextPath}/products?action=new" class="btn btn-sm btn-primary">Thêm Sản Phẩm</a>
                    </div>
                </div>
            </div>
        </section>

        <footer class="footer">
            <div class="container">
                <p>&copy; 2025 E-Commerce Sales Management System | Bài tập lớn môn Lập trình Web</p>
                <p>Made with ❤️ using Java Servlet + JSP + MySQL</p>
            </div>
        </footer>
    </div>
</body>
</html>