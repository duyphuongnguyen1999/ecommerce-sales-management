<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sản Phẩm Bán Chạy - E-Commerce Sales Management</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<jsp:include page="/WEB-INF/includes/header.jsp" />

<div class="container main-content">
    <h1 class="page-title">🔥 Top Sản Phẩm Bán Chạy</h1>

    <!-- Bảng Top Sản Phẩm -->
    <div class="table-responsive">
        <table class="stats-table">
            <thead>
                <tr>
                    <th>Xếp Hạng</th>
                    <th>Tên Sản Phẩm</th>
                    <th>Danh Mục</th>
                    <th>Doanh Thu</th>
                    <th>Lợi Nhuận</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="product" items="${topProducts}" varStatus="st">
                  <tr>
                    <td class="rank">
                        <c:choose>
                            <c:when test="${st.count == 1}">
                                <span class="medal medal-gold" title="Top 1">1</span>
                            </c:when>
                            <c:when test="${st.count == 2}">
                                <span class="medal medal-silver" title="Top 2">2</span>
                            </c:when>
                            <c:when test="${st.count == 3}">
                                <span class="medal medal-bronze" title="Top 3">3</span>
                            </c:when>
                            <c:otherwise>
                                ${st.count}
                            </c:otherwise>
                        </c:choose>
                    </td>

                    <td><strong>${product.name}</strong></td>
                    <td><span class="badge badge-category">${product.category}</span></td>
                    <td class="revenue">
                      <fmt:formatNumber value="${product.totalRevenue}" pattern="#,###" /> đ
                    </td>
                    <td class="profit">
                      <fmt:formatNumber value="${product.totalProfit}" pattern="#,###" /> đ
                    </td>
                  </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>

    <!-- Bảng Doanh Thu Theo Danh Mục -->
    <h2 class="section-title" style="margin-top:32px;">📊 Doanh Thu Theo Danh Mục</h2>

    <div class="table-responsive">
        <table class="stats-table">
            <thead>
                <tr>
                    <th>Danh Mục</th>
                    <th>Số Sản Phẩm Đã Bán</th>
                    <th>Tổng Doanh Thu</th>
                    <th>Tổng Lợi Nhuận</th>
                </tr>
            </thead>
            <tbody>
                <c:choose>
                    <c:when test="${empty categoryStats}">
                        <tr>
                            <td colspan="4" style="text-align:center;padding:16px;">
                                Không có dữ liệu thống kê doanh thu theo danh mục.
                            </td>
                        </tr>
                    </c:when>
                    <c:otherwise>
                        <c:forEach var="category" items="${categoryStats}">
                            <tr>
                                <td><span class="badge badge-category">${category.category}</span></td>
                                <td>${category.productsSold}</td>
                                <td class="revenue">
                                    <fmt:formatNumber value="${category.totalRevenue}" pattern="#,###" /> đ
                                </td>
                                <td class="profit">
                                    <fmt:formatNumber value="${category.totalProfit}" pattern="#,###" /> đ
                                </td>
                            </tr>
                        </c:forEach>
                    </c:otherwise>
                </c:choose>
            </tbody>
        </table>
    </div>

    <div class="back-link" style="margin-top:24px;">
        <a href="${pageContext.request.contextPath}/dashboard" class="btn btn-secondary">
            ⬅️ Quay Lại Dashboard
        </a>
    </div>
</div>

<jsp:include page="/WEB-INF/includes/footer.jsp" />
</body>
</html>
