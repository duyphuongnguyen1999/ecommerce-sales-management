<%@ page contentType="text/html;charset=UTF-8" language="java" isErrorPage="true" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>404 - Không Tìm Thấy Trang</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .error-container {
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            min-height: 80vh;
            text-align: center;
            padding: 2rem;
        }
        .error-code {
            font-size: 8rem;
            font-weight: bold;
            color: #f44336;
            margin: 0;
        }
        .error-message {
            font-size: 1.5rem;
            color: #666;
            margin: 1rem 0;
        }
        .error-icon {
            font-size: 5rem;
            margin-bottom: 1rem;
        }
    </style>
</head>
<body>
    <jsp:include page="/WEB-INF/includes/header.jsp" />
    
    <div class="error-container">
        <div class="error-icon">🔍</div>
        <h1 class="error-code">404</h1>
        <p class="error-message">Rất tiếc, trang bạn đang tìm không tồn tại!</p>
        <p>Trang có thể đã bị xóa, đổi tên hoặc tạm thời không khả dụng.</p>
        
        <div style="margin-top: 2rem;">
            <a href="${pageContext.request.contextPath}/" class="btn btn-primary">
                🏠 Về Trang Chủ
            </a>
            <a href="${pageContext.request.contextPath}/dashboard" class="btn btn-secondary">
                📊 Dashboard
            </a>
        </div>
    </div>
    
    <jsp:include page="/WEB-INF/includes/footer.jsp" />
</body>
</html>