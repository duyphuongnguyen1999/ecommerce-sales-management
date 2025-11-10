<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sản Phẩm Bán Nhanh - E-Commerce Sales Management</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <jsp:include page="/WEB-INF/includes/header.jsp" />

    <div class="container main-content">
        <h1 class="page-title">⚡ Top Sản Phẩm Bán Nhanh Nhất</h1>
        <p class="subtitle">Thời gian trung bình từ khi nhập hàng đến khi bán được</p>

        <div class="table-responsive">
            <table class="stats-table">
                <thead>
                    <tr>
                        <th>Xếp Hạng</th>
                        <th>Tên Sản Phẩm</th>
                        <th>Ngày Nhập</th>
                        <th>Ngày Bán</th>
                        <th>Thời Gian Bán</th>
                        <th>Lợi Nhuận</th>
                    </tr>
                </thead>
                <tbody>
                    <c:choose>
                        <c:when test="${empty fastestProducts}">
                            <tr>
                                <td colspan="6" style="text-align:center; padding:20px;">
                                    Không có dữ liệu sản phẩm bán nhanh để hiển thị.
                                </td>
                            </tr>
                        </c:when>
                        <c:otherwise>
                            <c:set var="rank" value="1" />
                            <c:forEach var="product" items="${fastestProducts}" varStatus="st">
                                <tr>
                                    <!-- Cột Xếp hạng -->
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

                                    <!-- Tên sản phẩm -->
                                    <td><strong>${product.name}</strong></td>

                                    <!-- Ngày nhập -->
                                    <td>
                                        <fmt:formatDate value="${product.importDateAsDate}"
                                                        pattern="dd/MM/yyyy HH:mm" />
                                    </td>

                                    <!-- Ngày bán -->
                                    <td>
                                        <fmt:formatDate value="${product.saleDateAsDate}"
                                                        pattern="dd/MM/yyyy HH:mm" />
                                    </td>

                                    <!-- Thời gian bán -->
                                    <td class="time-cell">
                                        <c:choose>
                                            <c:when test="${product.hours_to_sell < 24}">
                                                <span class="badge badge-success">
                                                    ⚡ ${product.hours_to_sell} giờ
                                                </span>
                                            </c:when>
                                            <c:when test="${product.hours_to_sell < 168}">
                                                <span class="badge badge-info">
                                                    <fmt:formatNumber value="${product.hours_to_sell / 24}" pattern="#0.00" /> ngày                                                </span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge badge-warning">
                                                    <fmt:formatNumber value="${product.hours_to_sell / 168}" pattern="#0.00" /> ngày
                                                </span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>

                                    <!-- Lợi nhuận -->
                                    <td class="profit">
                                        <fmt:formatNumber value="${product.profit}"
                                                          pattern="#,###" /> đ
                                    </td>
                                </tr>
                                <c:set var="rank" value="${rank + 1}" />
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </tbody>
            </table>
        </div>

        <div class="info-box">
            <h3>💡 Thông Tin</h3>
            <p>Sản phẩm bán nhanh thường là những sản phẩm:</p>
            <ul>
                <li>Có nhu cầu cao trên thị trường</li>
                <li>Giá cả cạnh tranh</li>
                <li>Chất lượng tốt và được tin dùng</li>
                <li>Được marketing hiệu quả</li>
            </ul>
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
