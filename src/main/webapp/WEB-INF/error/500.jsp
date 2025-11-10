<%@ page contentType="text/html;charset=UTF-8" language="java" isErrorPage="true" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>500 - Lỗi Server</title>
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
        .error-details {
            background: #f5f5f5;
            padding: 1rem;
            border-radius: 8px;
            margin-top: 2rem;
            text-align: left;
            max-width: 600px;
            display: none;
        }
    </style>
</head>
<body>
    <jsp:include page="/WEB-INF/includes/header.jsp" />
    
    <div class="error-container">
        <div class="error-icon">⚠️</div>
        <h1 class="error-code">500</h1>
        <p class="error-message">Đã xảy ra lỗi server!</p>
        <p>Rất tiếc, server đang gặp sự cố. Vui lòng thử lại sau.</p>
        
        <% if (request.getAttribute("javax.servlet.error.exception") != null) { %>
            <button onclick="document.getElementById('errorDetails').style.display='block'" 
                    class="btn btn-secondary" style="margin-top: 1rem;">
                🔍 Xem Chi Tiết Lỗi
            </button>
            
            <div id="errorDetails" class="error-details">
                <h3>Chi tiết lỗi:</h3>
                <p><strong>Exception:</strong> <%= exception.getClass().getName() %></p>
                <p><strong>Message:</strong> <%= exception.getMessage() %></p>
                <% if (application.getAttribute("debug") != null) { %>
                    <pre><%= exception.getStackTrace()[0] %></pre>
                <% } %>
            </div>
        <% } %>
        
        <div style="margin-top: 2rem;">
            <a href="${pageContext.request.contextPath}/" class="btn btn-primary">
                🏠 Về Trang Chủ
            </a>
            <a href="javascript:history.back()" class="btn btn-secondary">
                ⬅️ Quay Lại
            </a>
        </div>
    </div>
    
    <jsp:include page="/WEB-INF/includes/footer.jsp" />
</body>
</html>