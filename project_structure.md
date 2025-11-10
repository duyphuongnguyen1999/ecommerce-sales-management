# 🏗️ Cấu Trúc Dự Án E-Commerce Sales Management

## 📁 Cấu trúc thư mục

```
ecommerce-sales-management/
│
├── src/
│   └── main/
│       ├── java/
│       │   └── com/
│       │       └── ecommerce/
│       │           ├── config/
│       │           │   └── DatabaseConfig.java
│       │           ├── model/
│       │           │   └── Product.java
│       │           ├── dao/
│       │           │   ├── ProductDAO.java
│       │           │   └── StatsDAO.java
│       │           └── servlet/
│       │               ├── ProductServlet.java
│       │               ├── DashboardServlet.java
│       │               └── StatsServlet.java
│       │
│       └── webapp/
│           ├── WEB-INF/
│           │   ├── web.xml
│           │   ├── views/
│           │   │   ├── dashboard.jsp
│           │   │   ├── products.jsp
│           │   │   ├── product-form.jsp
│           │   │   ├── stats-overview.jsp
│           │   │   ├── stats-daily.jsp
│           │   │   ├── stats-weekly.jsp
│           │   │   ├── stats-monthly.jsp
│           │   │   ├── stats-yearly.jsp
│           │   │   ├── stats-top-products.jsp
│           │   │   └── stats-fastest-products.jsp
│           │   ├── includes/
│           │   │   ├── header.jsp
│           │   │   └── footer.jsp
│           │   └── lib/
│           │       └── mysql-connector-j-8.x.x.jar
│           ├── css/
│           │   └── style.css
│           └── index.jsp
│
├── database/
│   └── ecommerce_sales.sql
│
├── pom.xml (nếu dùng Maven)
└── README.md
```

## 🛠️ Công nghệ sử dụng

### Backend
- **Java 8+**
- **Java Servlet API 4.0**
- **JDBC** - Java Database Connectivity
- **JSP** - JavaServer Pages
- **JSTL** - JSP Standard Tag Library

### Database
- **MySQL 8.0+**
- **MySQL Connector/J 8.x**

### Server
- **Apache Tomcat 9.x** hoặc **10.x**

### Frontend
- **HTML5**
- **CSS3**
- **JavaScript (Vanilla)**

## 📦 Dependencies cần thiết

### Maven (pom.xml)
```xml
<dependencies>
    <!-- Servlet API -->
    <dependency>
        <groupId>javax.servlet</groupId>
        <artifactId>javax.servlet-api</artifactId>
        <version>4.0.1</version>
        <scope>provided</scope>
    </dependency>
    
    <!-- JSP API -->
    <dependency>
        <groupId>javax.servlet.jsp</groupId>
        <artifactId>javax.servlet.jsp-api</artifactId>
        <version>2.3.3</version>
        <scope>provided</scope>
    </dependency>
    
    <!-- JSTL -->
    <dependency>
        <groupId>javax.servlet</groupId>
        <artifactId>jstl</artifactId>
        <version>1.2</version>
    </dependency>
    
    <!-- MySQL Connector -->
    <dependency>
        <groupId>mysql</groupId>
        <artifactId>mysql-connector-java</artifactId>
        <version>8.0.33</version>
    </dependency>
</dependencies>
```

### Manual (Download JARs)
1. **MySQL Connector/J**: https://dev.mysql.com/downloads/connector/j/
2. **JSTL**: https://tomcat.apache.org/taglibs/standard/
3. Đặt các file JAR vào thư mục `WEB-INF/lib/`

## 🚀 Hướng dẫn cài đặt

### 1. Chuẩn bị môi trường

#### Cài đặt JDK
```bash
# Kiểm tra Java version
java -version

# Yêu cầu: Java 8 trở lên
```

#### Cài đặt MySQL
```bash
# Kiểm tra MySQL
mysql --version

# Khởi động MySQL service
# Windows: services.msc -> MySQL
# Linux: sudo systemctl start mysql
```

#### Cài đặt Apache Tomcat
1. Download từ: https://tomcat.apache.org/download-90.cgi
2. Giải nén vào thư mục (VD: C:\apache-tomcat-9.0.x)
3. Cấu hình CATALINA_HOME environment variable

### 2. Setup Database

```bash
# Đăng nhập MySQL
mysql -u root -p

# Chạy file SQL
source /path/to/ecommerce_sales.sql

# Hoặc import qua MySQL Workbench
```

### 3. Cấu hình kết nối Database

Mở file `DatabaseConfig.java` và cập nhật:

```java
private static final String URL = "jdbc:mysql://localhost:3306/ecommerce_sales";
private static final String USERNAME = "root";
private static final String PASSWORD = "your_password_here";
```

### 4. Build Project

#### Với Maven
```bash
mvn clean package
```

#### Với IDE (Eclipse/IntelliJ)
1. Import project as Dynamic Web Project
2. Add MySQL Connector JAR to build path
3. Configure Tomcat server
4. Build project

### 5. Deploy lên Tomcat

#### Cách 1: Copy WAR file
```bash
# Copy file WAR vào thư mục webapps của Tomcat
cp target/ecommerce-sales.war $CATALINA_HOME/webapps/
```

#### Cách 2: Deploy qua IDE
1. Configure Tomcat trong IDE
2. Add project to server
3. Start server

#### Cách 3: Deploy thủ công
1. Copy toàn bộ thư mục `webapp` vào `$CATALINA_HOME/webapps/ecommerce-sales/`
2. Restart Tomcat

### 6. Khởi động ứng dụng

```bash
# Start Tomcat
# Windows: $CATALINA_HOME\bin\startup.bat
# Linux/Mac: $CATALINA_HOME/bin/startup.sh

# Truy cập: http://localhost:8080/ecommerce-sales/
```

## 🧪 Kiểm tra kết nối Database

Tạo file test đơn giản:

```java
public class TestConnection {
    public static void main(String[] args) {
        try {
            Connection conn = DatabaseConfig.getConnection();
            System.out.println("Kết nối thành công!");
            conn.close();
        } catch (SQLException e) {
            System.out.println("Kết nối thất bại: " + e.getMessage());
        }
    }
}
```

## 📝 Tính năng chính

### 1. Quản lý sản phẩm
- ✅ Thêm sản phẩm mới
- ✅ Sửa thông tin sản phẩm
- ✅ Xóa sản phẩm
- ✅ Tìm kiếm sản phẩm
- ✅ Lọc theo trạng thái
- ✅ Đánh dấu đã bán

### 2. Thống kê doanh thu
- ✅ Thống kê theo ngày
- ✅ Thống kê theo tuần
- ✅ Thống kê theo tháng
- ✅ Thống kê theo năm
- ✅ Biểu đồ trực quan

### 3. Phân tích sản phẩm
- ✅ Top sản phẩm bán chạy nhất
- ✅ Sản phẩm bán nhanh nhất
- ✅ Phân tích theo danh mục
- ✅ Tính toán lợi nhuận tự động

### 4. Dashboard
- ✅ Tổng quan doanh thu
- ✅ Thống kê nhanh
- ✅ Quick actions
- ✅ Responsive design

## 🐛 Troubleshooting

### Lỗi kết nối Database
```
SQLException: Access denied for user
```
**Giải pháp**: Kiểm tra username/password trong DatabaseConfig.java

### Lỗi ClassNotFoundException
```
ClassNotFoundException: com.mysql.cj.jdbc.Driver
```
**Giải pháp**: Thêm MySQL Connector JAR vào WEB-INF/lib/

### Lỗi 404 - Page Not Found
**Giải pháp**: 
- Kiểm tra URL mapping trong servlet
- Đảm bảo web.xml được cấu hình đúng
- Kiểm tra context path

### Lỗi encoding tiếng Việt
**Giải pháp**:
```java
request.setCharacterEncoding("UTF-8");
response.setContentType("text/html; charset=UTF-8");
```

## 📊 Database Schema

### Bảng products
- id (PK)
- name
- import_price
- sale_price
- quantity
- import_location
- import_date
- sale_date
- category
- description
- status
- created_at
- updated_at

### Bảng revenue_stats
- id (PK)
- product_id (FK)
- revenue
- profit
- sale_date
- year, month, week, day_of_week

### Views
- top_selling_products
- fastest_selling_products
- monthly_revenue

## 🔒 Bảo mật

1. **SQL Injection Prevention**: Sử dụng PreparedStatement
2. **XSS Prevention**: Escape output trong JSP
3. **Input Validation**: Validate dữ liệu form
4. **Error Handling**: Custom error pages

## 📈 Mở rộng trong tương lai

- [ ] Thêm chức năng authentication
- [ ] Export báo cáo PDF/Excel
- [ ] Thêm biểu đồ Chart.js
- [ ] REST API endpoints
- [ ] Multi-user support
- [ ] Upload hình ảnh sản phẩm
- [ ] Email notifications

## 📚 Tài liệu tham khảo

- [Java Servlet Documentation](https://docs.oracle.com/javaee/7/api/javax/servlet/package-summary.html)
- [JSP Tutorial](https://docs.oracle.com/javaee/5/tutorial/doc/bnagx.html)
- [MySQL Documentation](https://dev.mysql.com/doc/)
- [Apache Tomcat Documentation](https://tomcat.apache.org/tomcat-9.0-doc/)

## 👨‍💻 Hỗ trợ

Nếu gặp vấn đề, vui lòng kiểm tra:
1. Logs trong `$CATALINA_HOME/logs/catalina.out`
2. Browser console (F12)
3. Database connection
4. Port conflicts (default: 8080)

---

**Note**: Đây là project mẫu cho bài tập lớn. Trong môi trường production cần thêm các biện pháp bảo mật và tối ưu hóa.