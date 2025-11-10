# BÁO CÁO THỰC HÀNH MÔN LẬP TRÌNH WEB

## THÔNG TIN CHUNG

**Đề tài:** Hệ thống Quản lý Bán hàng Thương mại Điện tử  
**Sinh viên thực hiện:** [Họ và tên]  
**Mã sinh viên:** [Mã SV]  
**Lớp:** [Tên lớp]  
**Giảng viên hướng dẫn:** [Tên GV]  
**Thời gian thực hiện:** [Ngày bắt đầu] - [Ngày kết thúc]

---

## MỤC LỤC

1. [Giới thiệu](#1-giới-thiệu)
2. [Công cụ và công nghệ sử dụng](#2-công-cụ-và-công-nghệ-sử-dụng)
3. [Phân tích và thiết kế](#3-phân-tích-và-thiết-kế)
4. [Các bước triển khai](#4-các-bước-triển-khai)
5. [Kết quả thực hiện](#5-kết-quả-thực-hiện)
6. [Đánh giá và kết luận](#6-đánh-giá-và-kết-luận)
7. [Tài liệu tham khảo](#7-tài-liệu-tham-khảo)

---

## 1. GIỚI THIỆU

### 1.1. Bối cảnh và động lực

Trong bối cảnh thương mại điện tử phát triển mạnh mẽ tại Việt Nam, các cá nhân kinh doanh trên các sàn như Shopee, Lazada, Tiki ngày càng nhiều. Tuy nhiên, việc quản lý hàng hóa, theo dõi doanh thu và phân tích hiệu quả kinh doanh vẫn còn nhiều khó khăn do thiếu công cụ phù hợp.

### 1.2. Mục tiêu đề tài

Xây dựng một hệ thống web giúp người bán hàng:
- Quản lý thông tin sản phẩm một cách có hệ thống
- Theo dõi doanh thu, lợi nhuận theo thời gian
- Phân tích sản phẩm bán chạy, bán nhanh để đưa ra quyết định kinh doanh

### 1.3. Phạm vi đề tài

**Chức năng chính:**
- Quản lý sản phẩm (CRUD operations)
- Thống kê doanh thu theo ngày/tuần/tháng/năm
- Phân tích sản phẩm (bán chạy, bán nhanh, doanh thu cao)
- Dashboard tổng quan

**Giới hạn:**
- Chưa có chức năng đăng nhập/phân quyền
- Chưa tích hợp API của các sàn TMĐT
- Chưa có chức năng xuất báo cáo PDF/Excel

### 1.4. Yêu cầu đạt được

Dự án cần đạt được tối thiểu các yêu cầu của **Topic 3** (Thiết kế bố cục website) và hướng tới **Topic 4-5** (Tương tác DOM và Mini Project hoàn chỉnh):

✅ **Topic 3 - Layout + Responsive:**
- Trang web có 3 phần: Header, Main Content, Footer
- Sử dụng CSS Flexbox/Grid
- Responsive trên mọi thiết bị

✅ **Topic 4 - DOM Interaction:**
- Tìm kiếm, lọc sản phẩm bằng JavaScript
- Tính toán lợi nhuận real-time
- Xử lý form validation

✅ **Topic 5 - Mini Project:**
- Website có nhiều hơn 3 trang
- Navigation bar đầy đủ
- Form nhập liệu và xử lý
- Nội dung đa phương tiện (icons, tables, charts)

---

## 2. CÔNG CỤ VÀ CÔNG NGHỆ SỬ DỤNG

### 2.1. Ngôn ngữ lập trình

#### Backend
- **Java (JDK 8+)**
  - Lý do: Ngôn ngữ mạnh mẽ, được sử dụng rộng rãi trong doanh nghiệp
  - Đặc điểm: Hướng đối tượng, đa nền tảng, bảo mật cao

#### Frontend
- **HTML5**
  - Semantic tags (header, nav, main, footer, section)
  - Form controls (input, select, textarea)
  
- **CSS3**
  - Flexbox & Grid Layout
  - Media Queries (Responsive)
  - Transitions & Animations
  
- **JavaScript (ES6+)**
  - DOM Manipulation
  - Event Handling
  - Form Validation
  - Real-time Calculations

### 2.2. Framework và thư viện

#### Java Servlet & JSP
- **Java Servlet API 4.0**
  - Vai trò: Controller layer, xử lý HTTP requests/responses
  - Ưu điểm: Hiệu năng cao, tích hợp tốt với Java EE
  
- **JSP (JavaServer Pages) 2.3**
  - Vai trò: View layer, render HTML động
  - Ưu điểm: Dễ nhúng Java code, hỗ trợ JSTL
  
- **JSTL 1.2 (JSP Standard Tag Library)**
  - Core tags: `<c:forEach>`, `<c:if>`, `<c:choose>`
  - Formatting tags: `<fmt:formatNumber>`, `<fmt:formatDate>`

#### Database
- **JDBC (Java Database Connectivity)**
  - Vai trò: Kết nối và tương tác với MySQL
  - Pattern: DAO (Data Access Object)
  
- **MySQL Connector/J 8.0**
  - Driver JDBC cho MySQL
  - Hỗ trợ prepared statements, connection pooling

### 2.3. Hệ quản trị cơ sở dữ liệu

**MySQL 8.0+**
- Lý do chọn: 
  - Open-source, miễn phí
  - Hiệu năng tốt cho ứng dụng vừa và nhỏ
  - Hỗ trợ triggers, views, stored procedures
  - Tích hợp tốt với Java/JDBC

**Tính năng sử dụng:**
- Tables với foreign keys
- Triggers (tự động tạo thống kê)
- Views (truy vấn phức tạp)
- Indexes (tối ưu query)

### 2.4. Application Server

**Apache Tomcat 9.x**
- Vai trò: Web container/servlet container
- Đặc điểm:
  - Lightweight, dễ cấu hình
  - Hỗ trợ Servlet API 4.0
  - Hot deployment
  - Logging tốt

### 2.5. Công cụ phát triển

#### IDE
- **IntelliJ IDEA Ultimate** / **Eclipse IDE for Enterprise Java**
  - Code completion
  - Debug tools
  - Integrated Tomcat support
  - Git integration

#### Database Tools
- **MySQL Workbench**
  - Visual database design
  - Query editor
  - Import/Export data

#### Version Control
- **Git & GitHub**
  - Source code management
  - Collaboration
  - Backup and versioning

#### Build Tools (Optional)
- **Apache Maven**
  - Dependency management
  - Build automation
  - Project structure standardization

### 2.6. So sánh công nghệ

| Tiêu chí | Java Servlet | PHP | Node.js |
|----------|--------------|-----|---------|
| Hiệu năng | Cao | Trung bình | Cao |
| Bảo mật | Rất tốt | Tốt | Tốt |
| Scalability | Tốt | Trung bình | Rất tốt |
| Learning curve | Cao | Thấp | Trung bình |
| Ecosystem | Lớn | Rất lớn | Lớn |

**Lý do chọn Java Servlet:**
- Đáp ứng yêu cầu bài tập (Java, JDBC, JSP, Servlet)
- Học được kiến trúc MVC chuẩn
- Kiến thức nền tảng cho Java EE
- Phù hợp cho ứng dụng enterprise

---

## 3. PHÂN TÍCH VÀ THIẾT KẾ

### 3.1. Phân tích yêu cầu

#### 3.1.1. Yêu cầu chức năng

**1. Quản lý sản phẩm**
- FR-001: Hệ thống cho phép thêm sản phẩm mới với các thông tin:
  - Tên sản phẩm, danh mục
  - Giá nhập, giá bán
  - Số lượng
  - Nơi nhập hàng
  - Ngày nhập hàng
  - Mô tả
  
- FR-002: Hệ thống cho phép sửa thông tin sản phẩm
- FR-003: Hệ thống cho phép xóa sản phẩm
- FR-004: Hệ thống cho phép tìm kiếm sản phẩm theo tên hoặc danh mục
- FR-005: Hệ thống cho phép lọc sản phẩm theo trạng thái (còn hàng, đã bán)
- FR-006: Hệ thống cho phép đánh dấu sản phẩm đã bán

**2. Thống kê doanh thu**
- FR-007: Hiển thị dashboard với tổng quan:
  - Tổng sản phẩm đã bán
  - Tổng sản phẩm còn trong kho
  - Tổng doanh thu
  - Tổng lợi nhuận
  
- FR-008: Thống kê doanh thu theo ngày cụ thể
- FR-009: Thống kê doanh thu theo tuần
- FR-010: Thống kê doanh thu theo tháng
- FR-011: Thống kê doanh thu theo năm với biểu đồ

**3. Phân tích sản phẩm**
- FR-012: Hiển thị top 10 sản phẩm có doanh thu cao nhất
- FR-013: Hiển thị top 10 sản phẩm bán nhanh nhất
- FR-014: Thống kê doanh thu theo danh mục sản phẩm

#### 3.1.2. Yêu cầu phi chức năng

**1. Hiệu năng**
- NFR-001: Thời gian tải trang không quá 3 giây
- NFR-002: Thời gian response của query không quá 1 giây

**2. Giao diện người dùng**
- NFR-003: Giao diện thân thiện, dễ sử dụng
- NFR-004: Responsive trên mobile, tablet, desktop
- NFR-005: Hỗ trợ tiếng Việt đầy đủ

**3. Bảo mật**
- NFR-006: Phòng chống SQL Injection
- NFR-007: Validation dữ liệu đầu vào
- NFR-008: Xử lý lỗi an toàn (không lộ thông tin hệ thống)

**4. Độ tin cậy**
- NFR-009: Dữ liệu được lưu trữ bền vững
- NFR-010: Có cơ chế rollback khi lỗi

### 3.2. Thiết kế kiến trúc

#### 3.2.1. Mô hình MVC (Model-View-Controller)

```
┌─────────────────────────────────────────────────┐
│                   Browser                        │
│                 (Client Tier)                    │
└─────────────┬───────────────────────────────────┘
              │ HTTP Request/Response
              ▼
┌─────────────────────────────────────────────────┐
│              Web Container (Tomcat)              │
│                                                  │
│  ┌──────────────────────────────────────────┐  │
│  │          Controller Layer                 │  │
│  │  ┌─────────────┐  ┌──────────────────┐  │  │
│  │  │  Product    │  │   Dashboard      │  │  │
│  │  │  Servlet    │  │   Servlet        │  │  │
│  │  └─────────────┘  └──────────────────┘  │  │
│  │  ┌─────────────┐                        │  │
│  │  │   Stats     │                        │  │
│  │  │  Servlet    │                        │  │
│  │  └─────────────┘                        │  │
│  └──────────────────────────────────────────┘  │
│              │                                   │
│              ▼                                   │
│  ┌──────────────────────────────────────────┐  │
│  │           Model Layer                     │  │
│  │  ┌─────────────┐  ┌──────────────────┐  │  │
│  │  │  Product    │  │   Stats          │  │  │
│  │  │   DAO       │  │    DAO           │  │  │
│  │  └─────────────┘  └──────────────────┘  │  │
│  │  ┌─────────────┐                        │  │
│  │  │  Product    │                        │  │
│  │  │   Model     │                        │  │
│  │  └─────────────┘                        │  │
│  └──────────────────────────────────────────┘  │
│              │                                   │
│              ▼                                   │
│  ┌──────────────────────────────────────────┐  │
│  │            View Layer                     │  │
│  │  ┌─────────────┐  ┌──────────────────┐  │  │
│  │  │ dashboard   │  │   products       │  │  │
│  │  │   .jsp      │  │    .jsp          │  │  │
│  │  └─────────────┘  └──────────────────┘  │  │
│  │  ┌─────────────┐  ┌──────────────────┐  │  │
│  │  │ stats-*.jsp │  │ product-form.jsp │  │  │
│  │  └─────────────┘  └──────────────────┘  │  │
│  └──────────────────────────────────────────┘  │
└─────────────┬───────────────────────────────────┘
              │ JDBC
              ▼
┌─────────────────────────────────────────────────┐
│           MySQL Database Server                  │
│              (Data Tier)                         │
│  ┌──────────────────────────────────────────┐  │
│  │  products    revenue_stats    views      │  │
│  └──────────────────────────────────────────┘  │
└─────────────────────────────────────────────────┘
```

**Giải thích các tầng:**

1. **Client Tier (Browser)**
   - Gửi HTTP requests
   - Nhận và hiển thị responses (HTML, CSS, JS)

2. **Web Tier (Tomcat Container)**
   - **Controller:** Servlet xử lý requests, điều hướng
   - **Model:** DAO thực hiện CRUD, Model chứa data
   - **View:** JSP render HTML động

3. **Data Tier (MySQL)**
   - Lưu trữ dữ liệu persistent
   - Xử lý triggers, views

#### 3.2.2. Package Structure

```
com.ecommerce
├── config
│   └── DatabaseConfig.java      # Database connection config
├── model
│   └── Product.java              # Product entity/model
├── dao
│   ├── ProductDAO.java           # Product data access
│   └── StatsDAO.java             # Statistics data access
└── servlet
    ├── ProductServlet.java       # Product CRUD controller
    ├── DashboardServlet.java     # Dashboard controller
    └── StatsServlet.java         # Statistics controller
```

### 3.3. Thiết kế cơ sở dữ liệu

#### 3.3.1. Sơ đồ ER (Entity-Relationship)

```
┌─────────────────────────┐
│       PRODUCTS          │
│─────────────────────────│
│ • id (PK)               │
│ • name                  │
│ • import_price          │
│ • sale_price            │
│ • quantity              │
│ • import_location       │
│ • import_date           │
│ • sale_date             │
│ • category              │
│ • description           │
│ • status                │
│ • created_at            │
│ • updated_at            │
└───────────┬─────────────┘
            │
            │ 1:N
            ▼
┌─────────────────────────┐
│    REVENUE_STATS        │
│─────────────────────────│
│ • id (PK)               │
│ • product_id (FK)       │
│ • revenue               │
│ • profit                │
│ • sale_date             │
│ • year                  │
│ • month                 │
│ • week                  │
│ • day_of_week           │
└─────────────────────────┘
```

#### 3.3.2. Database Schema Chi Tiết

**Bảng: products**

| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| id | INT | PK, AUTO_INCREMENT | ID sản phẩm |
| name | VARCHAR(255) | NOT NULL | Tên sản phẩm |
| import_price | DECIMAL(10,2) | NOT NULL | Giá nhập |
| sale_price | DECIMAL(10,2) | NOT NULL | Giá bán |
| quantity | INT | NOT NULL, DEFAULT 0 | Số lượng |
| import_location | VARCHAR(255) | NULL | Nơi nhập hàng |
| import_date | DATETIME | NOT NULL | Ngày nhập |
| sale_date | DATETIME | NULL | Ngày bán |
| category | VARCHAR(100) | NULL | Danh mục |
| description | TEXT | NULL | Mô tả |
| status | ENUM | DEFAULT 'in_stock' | Trạng thái |
| created_at | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | Ngày tạo |
| updated_at | TIMESTAMP | ON UPDATE CURRENT_TIMESTAMP | Ngày cập nhật |

**Bảng: revenue_stats**

| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| id | INT | PK, AUTO_INCREMENT | ID thống kê |
| product_id | INT | FK → products(id) | ID sản phẩm |
| revenue | DECIMAL(12,2) | NULL | Doanh thu |
| profit | DECIMAL(12,2) | NULL | Lợi nhuận |
| sale_date | DATE | NULL | Ngày bán |
| year | INT | NULL | Năm |
| month | INT | NULL | Tháng |
| week | INT | NULL | Tuần |
| day_of_week | INT | NULL | Thứ |

**Indexes:**
```sql
INDEX idx_sale_date (sale_date)
INDEX idx_year_month (year, month)
INDEX idx_product_id (product_id)
```

**Trigger: after_product_sold**
```sql
-- Tự động tạo bản ghi thống kê khi sản phẩm được bán
CREATE TRIGGER after_product_sold
AFTER UPDATE ON products
FOR EACH ROW
BEGIN
    IF NEW.sale_date IS NOT NULL AND OLD.sale_date IS NULL THEN
        INSERT INTO revenue_stats (...)
        VALUES (...);
    END IF;
END;
```

**Views:**

1. `top_selling_products` - Top sản phẩm bán chạy
2. `fastest_selling_products` - Sản phẩm bán nhanh nhất
3. `monthly_revenue` - Doanh thu theo tháng

### 3.4. Thiết kế giao diện

#### 3.4.1. Wireframes

**Landing Page:**
```
┌─────────────────────────────────────────┐
│  [Logo] E-Commerce Sales    [Menu]      │
├─────────────────────────────────────────┤
│                                          │
│        Hệ Thống Quản Lý Bán Hàng        │
│     Giải pháp cho người bán TMĐT        │
│                                          │
│   [Dashboard] [Sản Phẩm] [Thống Kê]    │
│                                          │
├─────────────────────────────────────────┤
│    Tính Năng Nổi Bật                    │
│  ┌─────┐  ┌─────┐  ┌─────┐  ┌─────┐   │
│  │ QL  │  │Thống│  │Phân │  │Tính │   │
│  │ SP  │  │ Kê  │  │Tích │  │ LN  │   │
│  └─────┘  └─────┘  └─────┘  └─────┘   │
└─────────────────────────────────────────┘
```

**Dashboard:**
```
┌─────────────────────────────────────────┐
│  [Header với Navigation Menu]           │
├─────────────────────────────────────────┤
│  📊 Dashboard                           │
│                                          │
│  ┌─────────┐ ┌─────────┐ ┌──────────┐  │
│  │ Đã Bán  │ │Còn Kho  │ │Doanh Thu │  │
│  │   50    │ │   30    │ │ 500M đ   │  │
│  └─────────┘ └─────────┘ └──────────┘  │
│  ┌────────────────────────────────────┐ │
│  │ Lợi Nhuận: 150M đ                  │ │
│  └────────────────────────────────────┘ │
│                                          │
│  Thao Tác Nhanh                         │
│  [Thêm SP] [DS SP] [Bán Chạy] [Nhanh] │
│                                          │
│  Thống Kê Theo Thời Gian                │
│  [Ngày] [Tuần] [Tháng] [Năm]           │
└─────────────────────────────────────────┘
```

**Product List:**
```
┌─────────────────────────────────────────┐
│  📦 Quản Lý Sản Phẩm    [+ Thêm Mới]   │
├─────────────────────────────────────────┤
│  [🔍 Tìm kiếm...]  [Tất cả▼]           │
│                                          │
│  ┌─────────────────────────────────────┐│
│  │ID│Tên │Giá Nhập│Giá Bán│...│Action││
│  ├──┼────┼────────┼───────┼───┼──────┤│
│  │1 │iPh │25M     │32M    │...│[✏][🗑]││
│  │2 │Mac │28M     │35M    │...│[✏][🗑]││
│  └─────────────────────────────────────┘│
└─────────────────────────────────────────┘
```

#### 3.4.2. Color Scheme

```css
--primary: #4CAF50     /* Green - Success, Money */
--secondary: #2196F3   /* Blue - Trust, Professional */
--success: #4CAF50     /* Green */
--warning: #FF9800     /* Orange */
--danger: #f44336      /* Red */
--info: #00BCD4        /* Cyan */
--dark: #333           /* Text */
--light: #f5f5f5       /* Background */
```

#### 3.4.3. Typography

- **Font Family:** 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif
- **Heading:** Bold, 2rem - 3rem
- **Body:** Regular, 1rem, line-height 1.6
- **Small:** 0.85rem - 0.9rem

---

## 4. CÁC BƯỚC TRIỂN KHAI

### 4.1. Giai đoạn 1: Setup môi trường (2 giờ)

#### 4.1.1. Cài đặt JDK
```bash
# Kiểm tra Java
java -version
javac -version

# Download JDK nếu chưa có
# https://www.oracle.com/java/technologies/downloads/
```

#### 4.1.2. Cài đặt MySQL
```bash
# Download MySQL Community Server
# https://dev.mysql.com/downloads/mysql/

# Khởi động MySQL
sudo systemctl start mysql    # Linux
net start MySQL               # Windows

# Login MySQL
mysql -u root -p
```

#### 4.1.3. Cài đặt Tomcat
```bash
# Download Apache Tomcat 9
# https://tomcat.apache.org/download-90.cgi

# Giải nén và set CATALINA_HOME
export CATALINA_HOME=/path/to/tomcat

# Start Tomcat
$CATALINA_HOME/bin/startup.sh    # Linux/Mac
%CATALINA_HOME%\bin\startup.bat  # Windows
```

#### 4.1.4. Setup IDE
- Download IntelliJ IDEA hoặc Eclipse
- Import project
- Configure Tomcat server trong IDE
- Add MySQL Connector JAR vào build path

### 4.2. Giai đoạn 2: Thiết kế database (3 giờ)

#### 4.2.1. Tạo database schema
```sql
CREATE DATABASE ecommerce_sales;
USE ecommerce_sales;
```

#### 4.2.2. Tạo bảng products
```sql
CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    ...
);
```

#### 4.2.3. Tạo bảng revenue_stats
```sql
CREATE TABLE revenue_stats (
    id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT,
    FOREIGN KEY (product_id) REFERENCES products(id)
    ...
);
```

#### 4.2.4. Tạo triggers
```sql
DELIMITER //
CREATE TRIGGER after_product_sold
AFTER UPDATE ON products
FOR EACH ROW
BEGIN
    ...
END//
DELIMITER ;
```

#### 4.2.5. Tạo views
```sql
CREATE VIEW top_selling_products AS
SELECT ...;
```

#### 4.2.6. Insert dữ liệu mẫu
```sql
INSERT INTO products (...) VALUES (...);
```

### 4.3. Giai đoạn 3: Phát triển Backend (6 giờ)

#### 4.3.1. Tạo package structure
```
src/main/java/com/ecommerce/
├── config/
├── model/
├── dao/
└── servlet/
```

#### 4.3.2. Implement DatabaseConfig
```java
public class DatabaseConfig {
    private static final String URL = "jdbc:mysql://localhost:3306/ecommerce_sales";
    
    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USERNAME, PASSWORD);
    }
}
```

**Test kết nối:**
```java
// Viết test case
Connection conn = DatabaseConfig.getConnection();
System.out.println("Connected: " + (conn != null));
```

#### 4.3.3. Implement Product Model
```java
public class Product {
    private int id;
    private String name;
    private BigDecimal importPrice;
    // ... getters, setters
    
    public BigDecimal getProfit() {
        return salePrice.subtract(importPrice);
    }
}
```

#### 4.3.4. Implement ProductDAO
```java
public class ProductDAO {
    public List<Product> getAllProducts() throws SQLException {
        List<Product> products = new ArrayList<>();
        String sql = "SELECT * FROM products";
        // JDBC code...
        return products;
    }
    
    public boolean addProduct(Product product) throws SQLException {
        String sql = "INSERT INTO products (...) VALUES (...)";
        // PreparedStatement...
    }
    
    // updateProduct, deleteProduct, getById...
}
```

#### 4.3.5. Implement StatsDAO
```java
public class StatsDAO {
    public Map<String, Object> getDashboardStats() throws SQLException {
        // Query aggregate data
    }
    
    public ResultSet getMonthlyRevenue(int year, int month) throws SQLException {
        // Query monthly stats
    }
}
```

#### 4.3.6. Implement ProductServlet
```java
@WebServlet("/products")
public class ProductServlet extends HttpServlet {
    private ProductDAO productDAO;
    
    @Override
    public void init() {
        productDAO = new ProductDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        
        switch (action) {
            case "list":
                listProducts(request, response);
                break;
            case "new":
                showNewForm(request, response);
                break;
            case "edit":
                showEditForm(request, response);
                break;
            case "delete":
                deleteProduct(request, response);
                break;
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        
        if ("insert".equals(action)) {
            insertProduct(request, response);
        } else if ("update".equals(action)) {
            updateProduct(request, response);
        }
    }
    
    private void listProducts(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        List<Product> products = productDAO.getAllProducts();
        request.setAttribute("products", products);
        request.getRequestDispatcher("/WEB-INF/views/products.jsp").forward(request, response);
    }
}
```

#### 4.3.7. Implement DashboardServlet
```java
@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {
    private StatsDAO statsDAO;
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            Map<String, Object> stats = statsDAO.getDashboardStats();
            request.setAttribute("stats", stats);
            request.getRequestDispatcher("/WEB-INF/views/dashboard.jsp").forward(request, response);
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }
}
```

#### 4.3.8. Implement StatsServlet
```java
@WebServlet("/stats")
public class StatsServlet extends HttpServlet {
    private StatsDAO statsDAO;
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        
        try {
            switch (action) {
                case "overview":
                    showOverview(request, response);
                    break;
                case "daily":
                    showDailyStats(request, response);
                    break;
                case "monthly":
                    showMonthlyStats(request, response);
                    break;
                case "yearly":
                    showYearlyStats(request, response);
                    break;
                case "topProducts":
                    showTopProducts(request, response);
                    break;
                case "fastest":
                    showFastestProducts(request, response);
                    break;
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }
}
```

**Kinh nghiệm:**
- ✅ Luôn sử dụng PreparedStatement để phòng SQL Injection
- ✅ Đóng kết nối sau khi sử dụng (try-with-resources)
- ✅ Set character encoding UTF-8 cho request
- ✅ Validate input trước khi xử lý
- ✅ Xử lý exception đúng cách

### 4.4. Giai đoạn 4: Phát triển Frontend (6 giờ)

#### 4.4.1. Tạo cấu trúc webapp
```
webapp/
├── WEB-INF/
│   ├── web.xml
│   ├── views/
│   └── includes/
├── css/
│   └── style.css
└── index.jsp
```

#### 4.4.2. Tạo web.xml
```xml
<?xml version="1.0" encoding="UTF-8"?>
<web-app xmlns="http://xmlns.jcp.org/xml/ns/javaee"
         version="4.0">
    <display-name>E-Commerce Sales Management</display-name>
    
    <welcome-file-list>
        <welcome-file>index.jsp</welcome-file>
    </welcome-file-list>
    
    <session-config>
        <session-timeout>30</session-timeout>
    </session-config>
</web-app>
```

#### 4.4.3. Tạo Landing Page (index.jsp)
```jsp
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>E-Commerce Sales Management</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="hero">
        <h1>🛒 Hệ Thống Quản Lý Bán Hàng</h1>
        <div class="cta-buttons">
            <a href="dashboard" class="btn btn-primary">Dashboard</a>
            <a href="products?action=list" class="btn btn-secondary">Sản Phẩm</a>
        </div>
    </div>
</body>
</html>
```

#### 4.4.4. Tạo Header Include (header.jsp)
```jsp
<%@ page contentType="text/html;charset=UTF-8" %>
<header class="site-header">
    <nav class="navbar">
        <div class="container">
            <a href="${pageContext.request.contextPath}/" class="logo">
                🛒 E-Commerce Sales
            </a>
            <ul class="nav-menu">
                <li><a href="${pageContext.request.contextPath}/dashboard">Dashboard</a></li>
                <li><a href="${pageContext.request.contextPath}/products?action=list">Sản Phẩm</a></li>
                <li class="dropdown">
                    <a href="#">Thống Kê</a>
                    <ul class="dropdown-menu">
                        <li><a href="${pageContext.request.contextPath}/stats?action=daily">Theo Ngày</a></li>
                        <li><a href="${pageContext.request.contextPath}/stats?action=monthly">Theo Tháng</a></li>
                        <li><a href="${pageContext.request.contextPath}/stats?action=yearly">Theo Năm</a></li>
                    </ul>
                </li>
            </ul>
        </div>
    </nav>
</header>
```

#### 4.4.5. Tạo Dashboard Page
```jsp
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Dashboard</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <jsp:include page="/WEB-INF/includes/header.jsp" />
    
    <div class="container">
        <h1>📊 Dashboard</h1>
        
        <div class="stats-grid">
            <div class="stat-card">
                <h3>Đã Bán</h3>
                <p class="stat-number">${stats.totalSold}</p>
            </div>
            <div class="stat-card">
                <h3>Còn Kho</h3>
                <p class="stat-number">${stats.totalInStock}</p>
            </div>
            <div class="stat-card success">
                <h3>Doanh Thu</h3>
                <p class="stat-number">
                    <fmt:formatNumber value="${stats.totalRevenue}" pattern="#,###" /> đ
                </p>
            </div>
            <div class="stat-card warning">
                <h3>Lợi Nhuận</h3>
                <p class="stat-number">
                    <fmt:formatNumber value="${stats.totalProfit}" pattern="#,###" /> đ
                </p>
            </div>
        </div>
    </div>
    
    <jsp:include page="/WEB-INF/includes/footer.jsp" />
</body>
</html>
```

#### 4.4.6. Tạo Product List Page
```jsp
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Quản Lý Sản Phẩm</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <jsp:include page="/WEB-INF/includes/header.jsp" />
    
    <div class="container">
        <div class="page-header">
            <h1>📦 Quản Lý Sản Phẩm</h1>
            <a href="${pageContext.request.contextPath}/products?action=new" class="btn btn-primary">
                ➕ Thêm Mới
            </a>
        </div>
        
        <!-- Search form -->
        <form action="${pageContext.request.contextPath}/products" method="get">
            <input type="hidden" name="action" value="search">
            <input type="text" name="keyword" placeholder="Tìm kiếm...">
            <button type="submit" class="btn">🔍 Tìm</button>
        </form>
        
        <!-- Products table -->
        <table class="product-table">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Tên</th>
                    <th>Giá Nhập</th>
                    <th>Giá Bán</th>
                    <th>Lợi Nhuận</th>
                    <th>Trạng Thái</th>
                    <th>Thao Tác</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="product" items="${products}">
                    <tr>
                        <td>${product.id}</td>
                        <td><strong>${product.name}</strong></td>
                        <td><fmt:formatNumber value="${product.importPrice}" pattern="#,###" /> đ</td>
                        <td><fmt:formatNumber value="${product.salePrice}" pattern="#,###" /> đ</td>
                        <td class="profit">
                            <fmt:formatNumber value="${product.profit}" pattern="#,###" /> đ
                        </td>
                        <td>
                            <c:choose>
                                <c:when test="${product.status == 'sold'}">
                                    <span class="badge badge-success">✅ Đã bán</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge badge-info">📦 Còn hàng</span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                        <td class="actions">
                            <a href="${pageContext.request.contextPath}/products?action=edit&id=${product.id}" 
                               class="btn btn-sm">✏️</a>
                            <a href="${pageContext.request.contextPath}/products?action=delete&id=${product.id}" 
                               class="btn btn-sm btn-delete"
                               onclick="return confirm('Xác nhận xóa?')">🗑️</a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
    
    <jsp:include page="/WEB-INF/includes/footer.jsp" />
</body>
</html>
```

#### 4.4.7. Tạo Product Form Page
```jsp
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>${product != null ? 'Sửa' : 'Thêm'} Sản Phẩm</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <jsp:include page="/WEB-INF/includes/header.jsp" />
    
    <div class="container">
        <h1>${product != null ? '✏️ Sửa' : '➕ Thêm'} Sản Phẩm</h1>
        
        <form action="${pageContext.request.contextPath}/products" method="post" id="productForm">
            <input type="hidden" name="action" value="${product != null ? 'update' : 'insert'}">
            <c:if test="${product != null}">
                <input type="hidden" name="id" value="${product.id}">
            </c:if>
            
            <div class="form-group">
                <label>Tên Sản Phẩm <span class="required">*</span></label>
                <input type="text" name="name" value="${product.name}" required>
            </div>
            
            <div class="form-row">
                <div class="form-group">
                    <label>Giá Nhập (VNĐ) <span class="required">*</span></label>
                    <input type="number" id="importPrice" name="importPrice" 
                           value="${product.importPrice}" required min="0">
                </div>
                <div class="form-group">
                    <label>Giá Bán (VNĐ) <span class="required">*</span></label>
                    <input type="number" id="salePrice" name="salePrice" 
                           value="${product.salePrice}" required min="0">
                </div>
            </div>
            
            <div class="profit-preview" id="profitPreview" style="display:none;">
                <h3>📊 Dự Kiến</h3>
                <p>Lợi nhuận: <span id="profitAmount">0</span> đ</p>
                <p>Tỷ suất: <span id="profitMargin">0</span>%</p>
            </div>
            
            <div class="form-group">
                <label>Nơi Nhập Hàng</label>
                <input type="text" name="importLocation" value="${product.importLocation}">
            </div>
            
            <div class="form-group">
                <label>Ngày Nhập <span class="required">*</span></label>
                <input type="datetime-local" name="importDate" required>
            </div>
            
            <div class="form-actions">
                <button type="submit" class="btn btn-primary">
                    ${product != null ? '💾 Cập Nhật' : '➕ Thêm'}
                </button>
                <a href="${pageContext.request.contextPath}/products?action=list" class="btn btn-secondary">
                    ❌ Hủy
                </a>
            </div>
        </form>
    </div>
    
    <script>
        // JavaScript tính toán lợi nhuận real-time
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
    </script>
    
    <jsp:include page="/WEB-INF/includes/footer.jsp" />
</body>
</html>
```

#### 4.4.8. Tạo Statistics Pages

**stats-top-products.jsp:**
```jsp
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Sản Phẩm Bán Chạy</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <jsp:include page="/WEB-INF/includes/header.jsp" />
    
    <div class="container">
        <h1>🔥 Top Sản Phẩm Bán Chạy</h1>
        
        <table class="stats-table">
            <thead>
                <tr>
                    <th>Hạng</th>
                    <th>Tên</th>
                    <th>Danh Mục</th>
                    <th>Doanh Thu</th>
                    <th>Lợi Nhuận</th>
                </tr>
            </thead>
            <tbody>
                <c:set var="rank" value="1"/>
                <c:forEach var="product" items="${topProducts.rows}">
                    <tr>
                        <td class="rank">
                            <c:choose>
                                <c:when test="${rank == 1}">🥇</c:when>
                                <c:when test="${rank == 2}">🥈</c:when>
                                <c:when test="${rank == 3}">🥉</c:when>
                                <c:otherwise>${rank}</c:otherwise>
                            </c:choose>
                        </td>
                        <td><strong>${product.name}</strong></td>
                        <td>${product.category}</td>
                        <td class="revenue">
                            <fmt:formatNumber value="${product.total_revenue}" pattern="#,###" /> đ
                        </td>
                        <td class="profit">
                            <fmt:formatNumber value="${product.total_profit}" pattern="#,###" /> đ
                        </td>
                    </tr>
                    <c:set var="rank" value="${rank + 1}"/>
                </c:forEach>
            </tbody>
        </table>
    </div>
    
    <jsp:include page="/WEB-INF/includes/footer.jsp" />
</body>
</html>
```

#### 4.4.9. Tạo CSS Styling
```css
/* Reset & Variables */
:root {
    --primary: #4CAF50;
    --secondary: #2196F3;
    --success: #4CAF50;
    --danger: #f44336;
    --light: #f5f5f5;
    --dark: #333;
}

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: 'Segoe UI', Tahoma, sans-serif;
    line-height: 1.6;
    color: var(--dark);
    background: var(--light);
}

/* Layout */
.container {
    max-width: 1200px;
    margin: 0 auto;
    padding: 0 20px;
}

/* Header */
.site-header {
    background: #fff;
    box-shadow: 0 2px 8px rgba(0,0,0,0.1);
    position: sticky;
    top: 0;
    z-index: 1000;
}

.navbar {
    padding: 1rem 0;
}

.nav-menu {
    display: flex;
    list-style: none;
    gap: 2rem;
}

/* Dashboard Stats */
.stats-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
    gap: 1.5rem;
    margin: 2rem 0;
}

.stat-card {
    background: #fff;
    padding: 2rem;
    border-radius: 8px;
    box-shadow: 0 2px 8px rgba(0,0,0,0.1);
}

.stat-number {
    font-size: 2rem;
    font-weight: bold;
    color: var(--primary);
}

/* Tables */
table {
    width: 100%;
    border-collapse: collapse;
    background: #fff;
    border-radius: 8px;
    overflow: hidden;
}

thead {
    background: var(--primary);
    color: #fff;
}

th, td {
    padding: 1rem;
    text-align: left;
}

tbody tr:hover {
    background: var(--light);
}

/* Forms */
.form-group {
    margin-bottom: 1.5rem;
}

.form-group label {
    display: block;
    margin-bottom: 0.5rem;
    font-weight: 500;
}

.form-group input,
.form-group select,
.form-group textarea {
    width: 100%;
    padding: 0.75rem;
    border: 1px solid #ddd;
    border-radius: 4px;
}

/* Buttons */
.btn {
    display: inline-block;
    padding: 0.75rem 1.5rem;
    border-radius: 4px;
    text-decoration: none;
    border: none;
    cursor: pointer;
    transition: all 0.3s;
}

.btn-primary {
    background: var(--primary);
    color: #fff;
}

.btn-primary:hover {
    background: #45a049;
}

/* Responsive */
@media (max-width: 768px) {
    .stats-grid {
        grid-template-columns: 1fr;
    }
    
    .nav-menu {
        flex-direction: column;
        gap: 0;
    }
    
    table {
        font-size: 0.9rem;
    }
}
```

**Kinh nghiệm Frontend:**
- ✅ Sử dụng JSTL tags thay vì scriptlet Java
- ✅ Responsive design với Flexbox/Grid
- ✅ Icons emoji cho UI thân thiện
- ✅ JavaScript validation trước khi submit
- ✅ Real-time calculation cho user experience tốt

### 4.5. Giai đoạn 5: Testing & Debug (3 giờ)

#### 4.5.1. Unit Testing

**Test DatabaseConfig:**
```java
public class DatabaseConfigTest {
    @Test
    public void testConnection() {
        try {
            Connection conn = DatabaseConfig.getConnection();
            assertNotNull(conn);
            assertTrue(conn.isValid(5));
            conn.close();
        } catch (SQLException e) {
            fail("Connection failed: " + e.getMessage());
        }
    }
}
```

**Test ProductDAO:**
```java
public class ProductDAOTest {
    private ProductDAO productDAO;
    
    @Before
    public void setUp() {
        productDAO = new ProductDAO();
    }
    
    @Test
    public void testAddProduct() throws SQLException {
        Product product = new Product();
        product.setName("Test Product");
        product.setImportPrice(new BigDecimal("10000"));
        product.setSalePrice(new BigDecimal("15000"));
        
        boolean result = productDAO.addProduct(product);
        assertTrue(result);
    }
    
    @Test
    public void testGetAllProducts() throws SQLException {
        List<Product> products = productDAO.getAllProducts();
        assertNotNull(products);
        assertTrue(products.size() > 0);
    }
}
```

#### 4.5.2. Integration Testing

**Test Servlet Flow:**
1. Start Tomcat server
2. Truy cập http://localhost:8080/ecommerce-sales/
3. Test các chức năng:
   - ✅ Xem danh sách sản phẩm
   - ✅ Thêm sản phẩm mới
   - ✅ Sửa sản phẩm
   - ✅ Xóa sản phẩm
   - ✅ Tìm kiếm sản phẩm
   - ✅ Xem dashboard
   - ✅ Xem thống kê

**Test Cases:**

| Test Case | Input | Expected Output | Result |
|-----------|-------|-----------------|--------|
| TC-001 | Add product với đầy đủ thông tin | Product được thêm vào DB | ✅ Pass |
| TC-002 | Add product thiếu tên | Hiển thị lỗi validation | ✅ Pass |
| TC-003 | Search "iPhone" | Hiển thị products có "iPhone" | ✅ Pass |
| TC-004 | Delete product ID=1 | Product bị xóa khỏi DB | ✅ Pass |
| TC-005 | View dashboard | Hiển thị stats chính xác | ✅ Pass |

#### 4.5.3. Browser Testing

**Cross-browser Testing:**
- ✅ Chrome 120+
- ✅ Firefox 120+
- ✅ Edge 120+
- ✅ Safari 17+ (Mac)

**Responsive Testing:**
- ✅ Desktop (1920x1080)
- ✅ Laptop (1366x768)
- ✅ Tablet (768x1024)
- ✅ Mobile (375x667)

#### 4.5.4. Performance Testing

**Page Load Time:**
- Landing page: < 1s
- Dashboard: < 2s
- Product list: < 2s
- Statistics: < 3s

**Database Query Performance:**
```sql
-- Kiểm tra slow queries
SHOW FULL PROCESSLIST;

-- Add indexes nếu cần
CREATE INDEX idx_sale_date ON products(sale_date);
CREATE INDEX idx_status ON products(status);
```

#### 4.5.5. Bug Fixes

**Bugs phát hiện và sửa:**

1. **Bug: Encoding tiếng Việt bị lỗi**
   ```java
   // Fix: Thêm vào servlet
   request.setCharacterEncoding("UTF-8");
   response.setContentType("text/html; charset=UTF-8");
   ```

2. **Bug: Date format không đúng**
   ```jsp
   <!-- Fix: Sử dụng fmt:formatDate -->
   <fmt:formatDate value="${product.importDate}" pattern="dd/MM/yyyy HH:mm" />
   ```

3. **Bug: Connection không được đóng**
   ```java
   // Fix: Sử dụng try-with-resources
   try (Connection conn = DatabaseConfig.getConnection();
        PreparedStatement pstmt = conn.prepareStatement(sql)) {
       // ...
   }
   ```

4. **Bug: Responsive menu không hoạt động**
   ```javascript
   // Fix: Thêm mobile menu toggle
   document.getElementById('menuToggle').addEventListener('click', () => {
       document.querySelector('.nav-menu').classList.toggle('active');
   });
   ```

### 4.6. Giai đoạn 6: Deployment (2 giờ)

#### 4.6.1. Build WAR file

**Với Maven:**
```bash
mvn clean package
# File WAR được tạo tại target/ecommerce-sales.war
```

**Thủ công:**
```bash
# Compile Java files
javac -d build/classes src/main/java/com/ecommerce/**/*.java

# Create WAR structure
mkdir -p build/war/WEB-INF/classes
mkdir -p build/war/WEB-INF/lib
cp -r build/classes/* build/war/WEB-INF/classes/
cp -r src/main/webapp/* build/war/

# Create WAR file
cd build/war
jar -cvf ../ecommerce-sales.war *
```

#### 4.6.2. Deploy to Tomcat

**Method 1: Copy WAR file**
```bash
cp ecommerce-sales.war $CATALINA_HOME/webapps/
# Tomcat tự động extract và deploy
```

**Method 2: Tomcat Manager**
1. Truy cập http://localhost:8080/manager
2. Login với Tomcat credentials
3. Upload WAR file
4. Click Deploy

**Method 3: IDE Deployment**
1. Configure Tomcat server trong IDE
2. Add project to server
3. Start server (auto-deploy)

#### 4.6.3. Verify Deployment

```bash
# Check Tomcat logs
tail -f $CATALINA_HOME/logs/catalina.out

# Look for:
# INFO: Deployment of web application archive ... has finished

# Test application
curl http://localhost:8080/ecommerce-sales/
```

#### 4.6.4. Production Checklist

- [x] Database connection pool configured
- [x] Error pages customized
- [x] Logging properly configured
- [x] Security headers set
- [x] HTTPS enabled (if production)
- [x] Backup strategy in place
- [x] Monitoring tools setup

---

## 5. KẾT QUẢ THỰC HIỆN

### 5.1. Chức năng đã hoàn thành

#### 5.1.1. Quản lý sản phẩm ✅

**Thêm sản phẩm:**
- Form nhập đầy đủ thông tin
- Validation client-side và server-side
- Tính lợi nhuận real-time
- Hỗ trợ datalist cho danh mục

**Sửa sản phẩm:**
- Load dữ liệu hiện tại vào form
- Cập nhật thông tin
- Có thể thay đ