<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<header class="site-header">
    <nav class="navbar">
        <div class="container">
            <a href="${pageContext.request.contextPath}/" class="logo">
                🛒 E-Commerce Sales
            </a>
            
            <ul class="nav-menu" id="navMenu">
                <li><a href="${pageContext.request.contextPath}/dashboard" class="nav-link">📊 Dashboard</a></li>
                <li><a href="${pageContext.request.contextPath}/products?action=list" class="nav-link">📦 Sản Phẩm</a></li>
                <li class="dropdown">
                    <a href="#" class="nav-link dropdown-toggle">📈 Thống Kê</a>
                    <ul class="dropdown-menu">
                        <li><a href="${pageContext.request.contextPath}/stats?action=overview">Tổng Quan</a></li>
                        <li><a href="${pageContext.request.contextPath}/stats?action=daily">Theo Ngày</a></li>
                        <li><a href="${pageContext.request.contextPath}/stats?action=weekly">Theo Tuần</a></li>
                        <li><a href="${pageContext.request.contextPath}/stats?action=monthly">Theo Tháng</a></li>
                        <li><a href="${pageContext.request.contextPath}/stats?action=yearly">Theo Năm</a></li>
                        <li><hr></li>
                        <li><a href="${pageContext.request.contextPath}/stats?action=topProducts">🔥 Bán Chạy</a></li>
                        <li><a href="${pageContext.request.contextPath}/stats?action=fastest">⚡ Bán Nhanh</a></li>
                    </ul>
                </li>
            </ul>
            
            <button class="mobile-menu-toggle" id="mobileMenuToggle">☰</button>
        </div>
    </nav>
</header>

<script>
    // Mobile menu toggle
    const mobileMenuToggle = document.getElementById('mobileMenuToggle');
    const navMenu = document.getElementById('navMenu');
    
    if (mobileMenuToggle) {
        mobileMenuToggle.addEventListener('click', function() {
            navMenu.classList.toggle('active');
        });
    }
    
    // Close mobile menu when clicking outside
    document.addEventListener('click', function(event) {
        const isClickInsideNav = navMenu.contains(event.target);
        const isClickOnToggle = mobileMenuToggle.contains(event.target);
        
        if (!isClickInsideNav && !isClickOnToggle && navMenu.classList.contains('active')) {
            navMenu.classList.remove('active');
        }
    });
    
    // Dropdown menu
    document.querySelectorAll('.dropdown').forEach(function(dropdown) {
        const toggle = dropdown.querySelector('.dropdown-toggle');
        
        // Desktop hover
        dropdown.addEventListener('mouseenter', function() {
            if (window.innerWidth > 768) {
                this.classList.add('active');
            }
        });
        
        dropdown.addEventListener('mouseleave', function() {
            if (window.innerWidth > 768) {
                this.classList.remove('active');
            }
        });
        
        // Mobile click
        if (toggle) {
            toggle.addEventListener('click', function(e) {
                if (window.innerWidth <= 768) {
                    e.preventDefault();
                    dropdown.classList.toggle('active');
                }
            });
        }
    });
</script>