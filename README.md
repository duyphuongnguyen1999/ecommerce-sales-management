# 🛒 E-Commerce Sales Management System

> Hệ thống quản lý bán hàng trên sàn thương mại điện tử - Bài tập lớn môn Lập trình Web

[![Java](https://img.shields.io/badge/Java-8+-orange.svg)](https://www.oracle.com/java/)
[![MySQL](https://img.shields.io/badge/MySQL-8.0+-blue.svg)](https://www.mysql.com/)
[![Tomcat](https://img.shields.io/badge/Tomcat-9.0+-yellow.svg)](https://tomcat.apache.org/)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

## 📋 Mô tả

Website quản lý bán hàng dành cho người bán trên các sàn thương mại điện tử như Shopee, Lazada, Tiki. Hệ thống giúp:

- 📦 Quản lý thông tin sản phẩm (giá nhập, giá bán, thời gian, nơi nhập)
- 📊 Thống kê doanh thu theo ngày/tuần/tháng/năm
- 🔥 Phân tích sản phẩm bán chạy, bán nhanh, doanh thu cao
- 💰 Tính toán lợi nhuận tự động

## ✨ Tính năng nổi bật

### 1. Quản lý sản phẩm
- Thêm/sửa/xóa sản phẩm
- Tìm kiếm và lọc sản phẩm
- Đánh dấu sản phẩm đã bán
- Tính toán lợi nhuận tự động

### 2. Thống kê doanh thu
- Dashboard tổng quan với các chỉ số KPI
- Báo cáo theo ngày/tuần/tháng/năm
- Biểu đồ trực quan
- Export dữ liệu

### 3. Phân tích thông minh
- Top 10 sản phẩm bán chạy nhất
- Sản phẩm bán nhanh nhất (thời gian từ nhập đến bán)
- Thống kê theo danh mục sản phẩm
- Doanh thu và lợi nhuận chi tiết

## 🛠️ Công nghệ sử dụng

| Công nghệ | Phiên bản | Mục đích |
|-----------|-----------|----------|
| Java | 8+ | Backend logic |
| Java Servlet | 4.0 | Controller layer |
| JSP | 2.3 | View layer |
| JDBC | - | Database connectivity |
| MySQL | 8.0+ | Database |
| Apache Tomcat | 9.x | Application server |
| HTML5/CSS3 | - | Frontend UI |


## 📦 Yêu cầu hệ thống

### Phần mềm cần cài đặt:
- ☕ JDK 8 trở lên
- 🗄️ MySQL Server 8.0+
- 🚀 Apache Tomcat 9.x hoặc 10.x
- 💻 IDE: Apache Netbean (khuyến nghị), Eclipse/IntelliJ IDEA hoặc VS Code

### Thư viện:
- MySQL Connector/J 8.x
- JSTL 1.2
- Servlet API 4.0

## 🚀 Hướng dẫn cài đặt nhanh

### Bước 1: Clone repository

```bash
git clone https://github.com/yourusername/ecommerce-sales-management.git
cd ecommerce-sales-management
```

### Bước 2: Setup Database

```bash
# Đăng nhập MySQL
mysql -u root -p

# Import database
source database/ecommerce_sales.sql;
source database/manual_insert_data_to_revenue_stats.sql;
```

### Bước 3: Cấu hình

Mở file `src/main/resources/db.properties` sửa cấu hình kết nối MySQL:

```java
db.host=yourHost
db.port=yourPort 
db.name=ecommerce_sales
db.username=yourUsername
db.password=yourPassword
```

### Bước 4: Build & Deploy

#### Với Maven:
```bash
mvn clean package
cp target/ecommerce-sales.war $CATALINA_HOME/webapps/
```

#### Với IDE:
1. Import project
2. Add Tomcat server configuration
3. Deploy to server
4. Start server

### Bước 5: Truy cập

```
http://localhost:8080/ecommerce-sales/
```

## 📸 Screenshots

### Dashboard
![Dashboard](./screenshots/dashboard.png)

### Quản lý sản phẩm
![Products](./screenshots/products.png)

### Thống kê
![Statistics](./screenshots/statistics.png)

## 📁 Cấu trúc Project

```
ecommerce-sales-management/
├── src/main/java/com/ecommerce/
│   ├── config/          # Database configuration
│   ├── model/           # Data models
│   ├── dao/             # Data Access Objects
│   └── servlet/         # Servlet controllers
├── src/main/webapp/
│   ├── WEB-INF/
│   │   ├── views/       # JSP pages
│   │   ├── includes/    # Header, Footer
│   │   └── web.xml      # Deployment descriptor
│   ├── css/             # Stylesheets
│   └── index.jsp        # Landing page
├── src/main/resources/
│   ├── db.properties    # Database connection configuration
├── database/
│   └── ecommerce_sales.sql
│   └── manual_insert_data_to_revenue_stats.sql
└── README.md
```

## 💡 Cách sử dụng

### Thêm sản phẩm mới

1. Vào trang **Dashboard** → Click "Thêm Sản Phẩm Mới"

![Dashboard](./screenshots/dashboard.png)

hoặc **Quản Lý Sản Phẩm** → Click "Thêm Sản Phẩm Mới"

![Products](./screenshots/products.png)

2. Điền thông tin:
   - Tên sản phẩm
   - Giá nhập, giá bán
   - Nơi nhập hàng
   - Danh mục
   - Số lượng
3. Hệ thống tự động tính lợi nhuận dự kiến
4. Click "Thêm Sản Phẩm"

![Add New Product](./screenshots/add_product.png)

### Đánh dấu sản phẩm đã bán

![Products](./screenshots/products.png)

1. Vào **Quản Lý Sản Phẩm**
2. Click nút ✅ ở sản phẩm cần đánh dấu
3. Hệ thống tự động:
   - Cập nhật trạng thái
   - Ghi nhận ngày bán
   - Tính toán vào thống kê

### Xem thống kê

![Statistics](./screenshots/statistics.png)

1. Vào **Thống Kê** từ menu
2. Chọn loại thống kê:
   - Theo ngày/tuần/tháng/năm
   - Top sản phẩm bán chạy
   - Sản phẩm bán nhanh
3. Xem biểu đồ và báo cáo chi tiết

## 🎯 Tính năng đặc biệt

### 1. Tự động tính toán lợi nhuận
```
Lợi nhuận = Giá bán - Giá nhập
Tỷ suất lợi nhuận = (Lợi nhuận / Giá bán) × 100%
```

### 2. Trigger tự động
Database sử dụng trigger để tự động tạo bản ghi thống kê khi sản phẩm được bán.

### 3. Views tối ưu
Sử dụng MySQL Views để truy vấn dữ liệu phức tạp nhanh chóng.

### 4. Responsive Design
Giao diện tự động điều chỉnh cho mobile, tablet, desktop.

## 📊 Database Schema

### Bảng `products`
Lưu trữ thông tin sản phẩm

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| id | INT | Primary Key |
| name | VARCHAR | Tên sản phẩm |
| import_price | DECIMAL | Giá nhập |
| sale_price | DECIMAL | Giá bán |
| import_date | DATETIME | Ngày nhập |
| sale_date | DATETIME | Ngày bán |
| status | ENUM | Trạng thái |

### Bảng `revenue_stats`
Lưu trữ thống kê doanh thu (được tạo tự động bởi trigger)

## 🐛 Troubleshooting

### Lỗi kết nối Database
```
SQLException: Access denied
```
➡️ Kiểm tra username/password trong `DatabaseConfig.java`

### Lỗi 404
```
HTTP Status 404 – Not Found
```
➡️ Kiểm tra:
- URL mapping trong servlet
- Context path của ứng dụng
- Tomcat đã khởi động chưa

### Lỗi encoding tiếng Việt
➡️ Đảm bảo:
```java
request.setCharacterEncoding("UTF-8");
```

## 🔐 Bảo mật

- ✅ Sử dụng PreparedStatement để phòng chống SQL Injection
- ✅ Input validation trên cả client và server
- ✅ XSS prevention trong JSP output
- ✅ Error handling với custom error pages

## 📝 To-Do List

- [ ] Thêm chức năng đăng nhập/đăng ký
- [ ] Export báo cáo ra PDF/Excel
- [ ] Thêm biểu đồ Chart.js
- [ ] API RESTful
- [ ] Upload hình ảnh sản phẩm
- [ ] Email notifications
- [ ] Multi-language support

## 🤝 Đóng góp

Mọi đóng góp đều được hoan nghênh! Vui lòng:

1. Fork project
2. Tạo branch mới (`git checkout -b feature/AmazingFeature`)
3. Commit changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to branch (`git push origin feature/AmazingFeature`)
5. Tạo Pull Request

## 📄 License

Project này sử dụng MIT License - xem file [LICENSE](LICENSE) để biết thêm chi tiết.

## 👨‍💻 Tác giả

**Nguyễn Duy Phương - D23 PTIT**
- 📧 Email: duyphuongnguyen1999@gmail.com
- 🐙 GitHub: [@duyphuongnguyen1999](https://github.com/duyphuongnguyen1999)
- 📱 Facebook: [Duy Phương Nguyễn](https://www.facebook.com/duyphuong.nguyen.1213)


## 📚 Tài liệu tham khảo

- [Java Servlet Tutorial](https://docs.oracle.com/javaee/7/tutorial/servlets.htm)
- [JSP Tutorial](https://www.javatpoint.com/jsp-tutorial)
- [MySQL Reference Manual](https://dev.mysql.com/doc/)
- [Apache Tomcat Documentation](https://tomcat.apache.org/tomcat-9.0-doc/)

---

<div align="center">
  <p>Made with ❤️ for Web Programming Course</p>
  <p>⭐ Nếu project hữu ích, hãy cho một star nhé!</p>
</div>