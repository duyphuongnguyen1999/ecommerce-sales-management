<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Danh Sách Sản Phẩm - E-Commerce Sales Management</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <jsp:include page="/WEB-INF/includes/header.jsp" />
    
    <div class="container main-content">
        <div class="page-header">
            <h1 class="page-title">📦 Quản Lý Sản Phẩm</h1>
            <a href="${pageContext.request.contextPath}/products?action=new" class="btn btn-primary">
                ➕ Thêm Sản Phẩm Mới
            </a>
        </div>
        
        <!-- Tìm kiếm và lọc -->
        <div class="search-filter">
            <form action="${pageContext.request.contextPath}/products" method="get" class="search-form">
                <input type="hidden" name="action" value="search">
                <input type="text" name="keyword" placeholder="Tìm kiếm sản phẩm..." value="${keyword}" class="search-input">
                <button type="submit" class="btn btn-search">🔍 Tìm kiếm</button>
            </form>
            
            <div class="filter-buttons">
                <a href="${pageContext.request.contextPath}/products?action=list" class="btn btn-filter">Tất cả</a>
                <a href="${pageContext.request.contextPath}/products?action=list&status=in_stock" class="btn btn-filter">Còn hàng</a>
                <a href="${pageContext.request.contextPath}/products?action=list&status=sold" class="btn btn-filter">Đã bán</a>
            </div>
        </div>
        
        <!-- Bảng sản phẩm -->
        <div class="table-responsive">
            <table class="product-table">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Tên Sản Phẩm</th>
                        <th>Danh Mục</th>
                        <th>Giá Nhập</th>
                        <th>Giá Bán</th>
                        <th>Lợi Nhuận</th>
                        <th>Ngày Nhập</th>
                        <th>Ngày Bán</th>
                        <th>Trạng Thái</th>
                        <th>Thao Tác</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="product" items="${products}">
                        <tr>
                            <td>${product.id}</td>
                            <td><strong>${product.name}</strong></td>
                            <td><span class="badge badge-category">${product.category}</span></td>
                            <td><fmt:formatNumber value="${product.importPrice}" pattern="#,###" /> đ</td>
                            <td><fmt:formatNumber value="${product.salePrice}" pattern="#,###" /> đ</td>
                            <td class="profit">
                                <fmt:formatNumber value="${product.profit}" pattern="#,###" /> đ
                                (<fmt:formatNumber value="${product.profitMargin}" pattern="#0.00" />%)
                            </td>
                            <td><fmt:formatDate value="${product.importDateAsDate}" pattern="dd/MM/yyyy HH:mm" /></td>
                            <td>
                                <c:choose>
                                    <c:when test="${product.saleDate != null}">
                                        <fmt:formatDate value="${product.saleDateAsDate}" pattern="dd/MM/yyyy HH:mm" />
                                    </c:when>
                                    <c:otherwise>
                                        <span class="text-muted">Chưa bán</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <c:choose>
                                    <c:when test="${product.status == 'sold'}">
                                        <span class="badge badge-success">✅ Đã bán</span>
                                    </c:when>
                                    <c:when test="${product.status == 'in_stock'}">
                                        <span class="badge badge-info">📦 Còn hàng</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge badge-warning">⏳ ${product.status}</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td class="actions">
                                <a href="${pageContext.request.contextPath}/products?action=edit&id=${product.id}" 
                                   class="btn btn-sm btn-edit" title="Sửa">✏️</a>
                                
                                <c:if test="${product.status == 'in_stock'}">
                                    <a href="${pageContext.request.contextPath}/products?action=markSold&id=${product.id}" 
                                       class="btn btn-sm btn-success" 
                                       onclick="return confirm('Xác nhận đánh dấu sản phẩm này đã bán?')" 
                                       title="Đánh dấu đã bán">✅</a>
                                </c:if>
                                
                                <a href="${pageContext.request.contextPath}/products?action=delete&id=${product.id}" 
                                   class="btn btn-sm btn-delete" 
                                   onclick="return confirm('Bạn có chắc muốn xóa sản phẩm này?')" 
                                   title="Xóa">🗑️</a>
                            </td>
                        </tr>
                    </c:forEach>
                    
                    <c:if test="${empty products}">
                        <tr>
                            <td colspan="10" class="text-center">
                                <p class="no-data">Không có sản phẩm nào</p>
                            </td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>
    
    <jsp:include page="/WEB-INF/includes/footer.jsp" />
</body>
</html>