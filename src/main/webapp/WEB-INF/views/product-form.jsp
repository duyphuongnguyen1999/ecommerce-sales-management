<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${product != null ? 'Sửa' : 'Thêm'} Sản Phẩm - E-Commerce Sales Management</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <jsp:include page="/WEB-INF/includes/header.jsp" />
    
    <div class="container main-content">
        <h1 class="page-title">
            ${product != null ? '✏️ Sửa Sản Phẩm' : '➕ Thêm Sản Phẩm Mới'}
        </h1>
        
        <div class="form-container">
            <form action="${pageContext.request.contextPath}/products" method="post" class="product-form" id="productForm">
                <input type="hidden" name="action" value="${product != null ? 'update' : 'insert'}">
                <c:if test="${product != null}">
                    <input type="hidden" name="id" value="${product.id}">
                </c:if>
                
                <div class="form-row">
                    <div class="form-group">
                        <label for="name">Tên Sản Phẩm <span class="required">*</span></label>
                        <input type="text" id="name" name="name" value="${product.name}" 
                               placeholder="VD: iPhone 15 Pro Max" required class="form-control">
                    </div>
                    
                    <div class="form-group">
                        <label for="category">Danh Mục <span class="required">*</span></label>
                        <input type="text" id="category" name="category" value="${product.category}" 
                               placeholder="VD: Điện thoại" required class="form-control"
                               list="categoryList">
                        <datalist id="categoryList">
                            <option value="Điện thoại">
                            <option value="Laptop">
                            <option value="Tablet">
                            <option value="Phụ kiện">
                            <option value="Đồng hồ">
                            <option value="Gaming">
                            <option value="Màn hình">
                        </datalist>
                    </div>
                </div>
                
                <div class="form-row">
                    <div class="form-group">
                        <label for="importPrice">Giá Nhập (VNĐ) <span class="required">*</span></label>
                        <input type="number" id="importPrice" name="importPrice" 
                               value="${product.importPrice}" 
                               placeholder="25000000" required min="0" step="1000" class="form-control">
                    </div>
                    
                    <div class="form-group">
                        <label for="salePrice">Giá Bán (VNĐ) <span class="required">*</span></label>
                        <input type="number" id="salePrice" name="salePrice" 
                               value="${product.salePrice}" 
                               placeholder="32000000" required min="0" step="1000" class="form-control">
                    </div>
                    
                    <div class="form-group">
                        <label for="quantity">Số Lượng <span class="required">*</span></label>
                        <input type="number" id="quantity" name="quantity" 
                               value="${product.quantity != 0 ? product.quantity : 1}" 
                               placeholder="1" required min="1" class="form-control">
                    </div>
                </div>
                
                <div class="form-row">
                    <div class="form-group">
                        <label for="importLocation">Nơi Nhập Hàng <span class="required">*</span></label>
                        <input type="text" id="importLocation" name="importLocation" 
                               value="${product.importLocation}" 
                               placeholder="VD: Apple Store Hà Nội" required class="form-control">
                    </div>
                    
                    <div class="form-group">
                        <label for="importDate">Ngày Nhập <span class="required">*</span></label>
                        <input type="datetime-local" id="importDate" name="importDate" 
                               value="<fmt:formatDate value='${product.importDateAsDate}' pattern='yyyy-MM-dd\'T\'HH:mm' />" 
                               required class="form-control">
                    </div>
                </div>
                
                <c:if test="${product != null}">
                    <div class="form-row">
                        <div class="form-group">
                            <label for="status">Trạng Thái</label>
                            <select id="status" name="status" class="form-control">
                                <option value="in_stock" ${product.status == 'in_stock' ? 'selected' : ''}>Còn hàng</option>
                                <option value="sold" ${product.status == 'sold' ? 'selected' : ''}>Đã bán</option>
                                <option value="pending" ${product.status == 'pending' ? 'selected' : ''}>Đang chờ</option>
                            </select>
                        </div>
                        
                        <div class="form-group">
                            <label for="saleDate">Ngày Bán (nếu đã bán)</label>
                            <input type="datetime-local" id="saleDate" name="saleDate" 
                                   value="<fmt:formatDate value='${product.saleDateAsDate}' pattern='yyyy-MM-dd\'T\'HH:mm' />" 
                                   class="form-control">
                        </div>
                    </div>
                </c:if>
                
                <div class="form-group">
                    <label for="description">Mô Tả</label>
                    <textarea id="description" name="description" rows="4" 
                              placeholder="Mô tả chi tiết về sản phẩm..." class="form-control">${product.description}</textarea>
                </div>
                
                <div class="profit-preview" id="profitPreview" style="display:none;">
                    <h3>📊 Dự Kiến</h3>
                    <p>Lợi nhuận: <span id="profitAmount" class="highlight">0</span> đ</p>
                    <p>Tỷ suất: <span id="profitMargin" class="highlight">0</span>%</p>
                </div>
                
                <div class="form-actions">
                    <button type="submit" class="btn btn-primary">
                        ${product != null ? '💾 Cập Nhật' : '➕ Thêm Sản Phẩm'}
                    </button>
                    <a href="${pageContext.request.contextPath}/products?action=list" class="btn btn-secondary">
                        ❌ Hủy
                    </a>
                </div>
            </form>
        </div>
    </div>
    
    <jsp:include page="/WEB-INF/includes/footer.jsp" />
    
    <script>
        // Tính toán lợi nhuận tự động
        const importPriceInput = document.getElementById('importPrice');
        const salePriceInput = document.getElementById('salePrice');
        const profitPreview = document.getElementById('profitPreview');
        const profitAmount = document.getElementById('profitAmount');
        const profitMargin = document.getElementById('profitMargin');
        
        function calculateProfit() {
            const importPrice = parseFloat(importPriceInput.value) || 0;
            const salePrice = parseFloat(salePriceInput.value) || 0;
            
            if (importPrice > 0 && salePrice > 0) {
                const profit = salePrice - importPrice;
                const margin = ((profit / salePrice) * 100).toFixed(2);
                
                profitAmount.textContent = profit.toLocaleString('vi-VN');
                profitMargin.textContent = margin;
                profitPreview.style.display = 'block';
            } else {
                profitPreview.style.display = 'none';
            }
        }
        
        importPriceInput.addEventListener('input', calculateProfit);
        salePriceInput.addEventListener('input', calculateProfit);
        
        // Tính toán ngay khi trang load (cho edit form)
        window.addEventListener('load', calculateProfit);
        
        // Set giá trị mặc định cho ngày nhập nếu là form thêm mới
        <c:if test="${product == null}">
        const now = new Date();
        now.setMinutes(now.getMinutes() - now.getTimezoneOffset());
        document.getElementById('importDate').value = now.toISOString().slice(0, 16);
        </c:if>
    </script>
</body>
</html>