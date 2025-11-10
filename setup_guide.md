# 🚀 HƯỚNG DẪN CÀI ĐẶT CHI TIẾT

## Phần 1: Chuẩn Bị Môi Trường

### 1.1. Cài Đặt JDK

#### Windows:
```bash
# 1. Download JDK 8 hoặc 11 từ:
# https://www.oracle.com/java/technologies/downloads/

# 2. Cài đặt và set JAVA_HOME
setx JAVA_HOME "C:\Program Files\Java\jdk1.8.0_xxx"
setx PATH "%PATH%;%JAVA_HOME%\bin"

# 3. Kiểm tra
java -version
javac -version
```

#### Linux/Mac:
```bash
# Ubuntu/Debian
sudo apt update
sudo apt install openjdk-8-jdk

# Mac (với Homebrew)
brew install openjdk@8

# Kiểm tra
java -version
```

### 1.2. Cài Đặt MySQL

#### Windows:
```bash
# 1. Download MySQL Community Server:
# https://dev.mysql.com/downloads/mysql/

# 2. Chạy installer và làm theo hướng dẫn
# 3. Nhớ password của root user

# 4. Khởi động MySQL
net start MySQL
```

#### Linux:
```bash
# Ubuntu/Debian
sudo apt update
sudo apt install mysql-server

# Start MySQL
sudo systemctl start mysql
sudo systemctl enable mysql

# Secure installation
sudo mysql_secure_installation
```

#### Mac:
```bash
# Với Homebrew
brew install mysql

# Start MySQL
brew services start mysql
```

### 1.3. Cài Đặt Apache Tomcat

#### Windows:
```bash
# 1. Download Tomcat 9 từ:
# https://tomcat.apache.org/download-90.cgi
# Chọn "Core" -> "zip" (Windows)

# 2. Giải nén vào C:\apache-tomcat-9.0.x

# 3. Set CATALINA_HOME
setx CATALINA_HOME "C:\apache-tomcat-9.0.x"

# 4. Start Tomcat
cd %CATALINA_HOME%\bin
startup.bat

# 5. Truy cập http://localhost:8080 để kiểm tra
```

#### Linux/Mac:
```bash
# 1. Download
cd ~
wget https://dlcdn.apache.org/tomcat/tomcat-9/v9.0.x/bin/apache-tomcat-9.0.x.tar.gz

# 2. Giải nén
tar -xzf apache-tomcat-9.0.x.tar.gz
sudo mv apache-tomcat-9.0.x /opt/tomcat

# 3. Set CATALINA_HOME
echo 'export CATALINA_HOME=/opt/tomcat' >> ~/.bashrc
source ~/.bashrc

# 4. Start Tomcat
$CATALINA_HOME/bin/startup.sh
```

### 1.4. Cài Đặt IDE (Khuyến nghị IntelliJ IDEA)

#### IntelliJ IDEA Community (Free):
```bash
# Download từ: https://www.jetbrains.com/idea/download/
# Hoặc Ultimate (có trial 30 ngày)
```

#### Eclipse IDE for Enterprise Java:
```bash
# Download từ: https://www.eclipse.org/downloads/
# Chọn "Eclipse IDE for Enterprise Java and Web Developers"
```

---

## Phần 2: Setup Database

### 2.1. Đăng Nhập MySQL

```bash
# Windows
mysql -u root -p

# Linux/Mac
sudo mysql -u root -p

# Hoặc nếu không có password
mysql -u root
```

### 2.2. Tạo Database và Import Schema

```sql
-- Tạo database
CREATE DATABASE IF NOT EXISTS ecommerce_sales CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Sử dụng database
USE ecommerce_sales;

-- Sau đó copy toàn bộ nội dung từ file ecommerce_sales.sql và execute
```

### 2.3. Tạo User (Optional - khuyến nghị cho production)

```sql
-- Tạo user riêng cho application
CREATE USER 'ecommerce_user'@'localhost' IDENTIFIED BY 'your_secure_password';

-- Cấp quyền
GRANT ALL PRIVILEGES ON ecommerce_sales.* TO 'ecommerce_user'@'localhost';

-- Reload privileges
FLUSH PRIVILEGES;
```

### 2.4. Verify Database

```sql
-- Kiểm tra tables
SHOW TABLES;

-- Kiểm tra dữ liệu mẫu
SELECT COUNT(*) FROM products;
SELECT * FROM products LIMIT 5;

-- Kiểm tra triggers
SHOW TRIGGERS;

-- Kiểm tra views
SHOW FULL TABLES WHERE table_type = 'VIEW';
```

---

## Phần 3: Clone và Cấu Hình Project

### 3.1. Clone Repository

```bash
# Clone từ GitHub
git clone https://github.com/yourusername/ecommerce-sales-management.git

# Hoặc download ZIP và giải nén
cd ecommerce-sales-management
```

### 3.2. Cấu Hình Database Connection

Mở file: `src/main/java/com/ecommerce/config/DatabaseConfig.java`

```java
public class DatabaseConfig {
    // Thay đổi các thông tin sau cho phù hợp
    private static final String URL = "jdbc:mysql://localhost:3306/ecommerce_sales?useSSL=false&serverTimezone=UTC";
    private static final String USERNAME = "root";        // Đổi thành username của bạn
    private static final String PASSWORD = "";            // Đổi thành password của bạn
    
    // ...
}
```

**Lưu ý:**
- Nếu MySQL của bạn chạy trên port khác 3306, thay đổi trong URL
- Nếu bạn tạo user riêng (ecommerce_user), thay đổi USERNAME và PASSWORD tương ứng

---

## Phần 4: Build Project

### 4.1. Với Maven (Khuyến nghị)

```bash
# Từ thư mục root của project
mvn clean install

# File WAR được tạo tại: target/ecommerce-sales.war
```

### 4.2. Với IDE

#### IntelliJ IDEA:
```
1. File → Open → Chọn thư mục project
2. IDE sẽ tự động detect Maven project
3. Chờ Maven download dependencies
4. Build → Build Project (Ctrl+F9)
```

#### Eclipse:
```
1. File → Import → Existing Maven Projects
2. Chọn thư mục project
3. Chờ Maven download dependencies
4. Project → Build Project
```

### 4.3. Download Dependencies Manually (Nếu không dùng Maven)

```bash
# Download các file JAR sau và đặt vào WEB-INF/lib/:

1. MySQL Connector/J 8.0.33
   https://dev.mysql.com/downloads/connector/j/
   
2. JSTL 1.2
   https://repo1.maven.org/maven2/javax/servlet/jstl/1.2/jstl-1.2.jar
   
3. Standard Taglibs 1.2
   https://repo1.maven.org/maven2/taglibs/standard/1.1.2/standard-1.1.2.jar
```

---

## Phần 5: Deploy to Tomcat

### 5.1. Method 1: Copy WAR File (Đơn giản nhất)

```bash
# Copy file WAR vào webapps của Tomcat
cp target/ecommerce-sales.war $CATALINA_HOME/webapps/

# Windows
copy target\ecommerce-sales.war %CATALINA_HOME%\webapps\

# Tomcat sẽ tự động extract và deploy
# Chờ vài giây
```

### 5.2. Method 2: Deploy qua IDE

#### IntelliJ IDEA:

```
1. Run → Edit Configurations
2. Click + → Tomcat Server → Local
3. Configure Tomcat home directory
4. Deployment tab → + → Artifact → ecommerce-sales:war exploded
5. Application context: /ecommerce-sales
6. Click OK
7. Click Run (Shift+F10)
```

#### Eclipse:

```
1. Window → Preferences → Server → Runtime Environments
2. Add → Apache Tomcat v9.0
3. Chọn Tomcat installation directory
4. Right-click project → Run As → Run on Server
5. Chọn Tomcat server vừa tạo
```

### 5.3. Method 3: Manual Deployment

```bash
# Copy toàn bộ thư mục webapp
cp -r src/main/webapp/* $CATALINA_HOME/webapps/ecommerce-sales/

# Copy compiled classes
cp -r target/classes/* $CATALINA_HOME/webapps/ecommerce-sales/WEB-INF/classes/

# Copy libraries
cp target/ecommerce-sales/WEB-INF/lib/* $CATALINA_HOME/webapps/ecommerce-sales/WEB-INF/lib/
```

---

## Phần 6: Start Application

### 6.1. Start Tomcat

```bash
# Windows
%CATALINA_HOME%\bin\startup.bat

# Linux/Mac
$CATALINA_HOME/bin/startup.sh
```

### 6.2. Verify Deployment

```bash
# Check Tomcat logs
tail -f $CATALINA_HOME/logs/catalina.out

# Tìm dòng:
# INFO: Deployment of web application directory [.../ecommerce-sales] has finished
```

### 6.3. Access Application

Mở browser và truy cập:

```
http://localhost:8080/ecommerce-sales/
```

**Các URL quan trọng:**
- Landing page: `http://localhost:8080/ecommerce-sales/`
- Dashboard: `http://localhost:8080/ecommerce-sales/dashboard`
- Products: `http://localhost:8080/ecommerce-sales/products?action=list`
- Statistics: `http://localhost:8080/ecommerce-sales/stats?action=overview`

---

## Phần 7: Troubleshooting

### 7.1. Lỗi: Port 8080 already in use

```bash
# Windows - Tìm process đang dùng port 8080
netstat -ano | findstr :8080
taskkill /PID <PID> /F

# Linux/Mac
lsof -i :8080
kill -9 <PID>

# Hoặc đổi port Tomcat
# Edit $CATALINA_HOME/conf/server.xml
<Connector port="8081" protocol="HTTP/1.1" ...>
```

### 7.2. Lỗi: Cannot connect to database

```bash
# Kiểm tra MySQL có chạy không
# Windows
sc query MySQL

# Linux
sudo systemctl status mysql

# Test kết nối
mysql -u root -p -e "SELECT 1"

# Kiểm tra firewall
# Windows
netsh advfirewall firewall add rule name="MySQL" dir=in action=allow protocol=TCP localport=3306
```

### 7.3. Lỗi: ClassNotFoundException - MySQL Driver

```bash
# Đảm bảo mysql-connector-java-8.0.33.jar có trong:
# - WEB-INF/lib/ (nếu deploy manual)
# - Hoặc được Maven download (check pom.xml)

# Verify
jar -tf target/ecommerce-sales.war | grep mysql
```

### 7.4. Lỗi: Encoding tiếng Việt

```bash
# Add vào server.xml của Tomcat
<Connector port="8080" protocol="HTTP/1.1"
           URIEncoding="UTF-8"
           useBodyEncodingForURI="true"/>

# Add filter trong web.xml (đã có sẵn)
```

### 7.5. Lỗi: 404 - Servlet not found

```bash
# Kiểm tra @WebServlet annotation
# Hoặc kiểm tra web.xml có đúng servlet-mapping

# Verify deployment
ls $CATALINA_HOME/webapps/ecommerce-sales/WEB-INF/classes/com/ecommerce/servlet/

# Check logs
tail -f $CATALINA_HOME/logs/localhost.log
```

---

## Phần 8: Testing

### 8.1. Test Database Connection

Tạo file test: `src/test/java/TestConnection.java`

```java
import com.ecommerce.config.DatabaseConfig;
import java.sql.Connection;

public class TestConnection {
    public static void main(String[] args) {
        try {
            Connection conn = DatabaseConfig.getConnection();
            System.out.println("✅ Connected successfully!");
            conn.close();
        } catch (Exception e) {
            System.out.println("❌ Connection failed: " + e.getMessage());
            e.printStackTrace();
        }
    }
}
```

Compile và chạy:
```bash
javac -cp .:mysql-connector-java-8.0.33.jar src/test/java/TestConnection.java
java -cp .:mysql-connector-java-8.0.33.jar TestConnection
```

### 8.2. Test Application Functions

**Checklist:**
- [ ] Landing page hiển thị đúng
- [ ] Navigation menu hoạt động
- [ ] Dashboard hiển thị stats
- [ ] Thêm sản phẩm mới
- [ ] Sửa sản phẩm
- [ ] Xóa sản phẩm
- [ ] Tìm kiếm sản phẩm
- [ ] Lọc theo trạng thái
- [ ] Đánh dấu đã bán
- [ ] Xem thống kê theo ngày/tuần/tháng/năm
- [ ] Top sản phẩm bán chạy
- [ ] Sản phẩm bán nhanh
- [ ] Responsive trên mobile

---

## Phần 9: Development Tips

### 9.1. Hot Reload (Development Mode)

IntelliJ IDEA:
```
Run → Edit Configurations → Tomcat → Server tab
→ Check "On Update action: Redeploy"
→ Check "On frame deactivation: Update classes and resources"
```

### 9.2. Debug Mode

```bash
# Start Tomcat in debug mode
# Windows
%CATALINA_HOME%\bin\catalina.bat jpda start

# Linux/Mac
$CATALINA_HOME/bin/catalina.sh jpda start

# Connect debugger to port 8000
```

### 9.3. Logging

Add vào `DatabaseConfig.java`:
```java
private static final boolean DEBUG = true;

public static Connection getConnection() throws SQLException {
    if (DEBUG) {
        System.out.println("Connecting to database...");
    }
    Connection conn = DriverManager.getConnection(URL, USERNAME, PASSWORD);
    if (DEBUG) {
        System.out.println("Connected successfully!");
    }
    return conn;
}
```

---

## Phần 10: Production Deployment (Optional)

### 10.1. Database Optimization

```sql
-- Add indexes
CREATE INDEX idx_sale_date ON products(sale_date);
CREATE INDEX idx_status ON products(status);
CREATE INDEX idx_category ON products(category);

-- Optimize tables
OPTIMIZE TABLE products;
OPTIMIZE TABLE revenue_stats;
```

### 10.2. Security Hardening

```java
// Use connection pooling
// Add to DatabaseConfig.java
private static HikariDataSource dataSource;

static {
    HikariConfig config = new HikariConfig();
    config.setJdbcUrl(URL);
    config.setUsername(USERNAME);
    config.setPassword(PASSWORD);
    config.setMaximumPoolSize(10);
    dataSource = new HikariDataSource(config);
}
```

### 10.3. Enable HTTPS

```bash
# Generate keystore
keytool -genkey -alias tomcat -keyalg RSA -keystore keystore.jks

# Add to server.xml
<Connector port="8443" protocol="org.apache.coyote.http11.Http11NioProtocol"
           maxThreads="150" SSLEnabled="true">
    <SSLHostConfig>
        <Certificate certificateKeystoreFile="conf/keystore.jks"
                     type="RSA" />
    </SSLHostConfig>
</Connector>
```

---

## 🎉 Hoàn Thành!

Nếu mọi thứ chạy tốt, bạn sẽ thấy:
- ✅ Trang chủ với giao diện đẹp
- ✅ Dashboard với thống kê
- ✅ Quản lý sản phẩm CRUD
- ✅ Thống kê đa dạng
- ✅ Responsive design

**Các bước tiếp theo:**
1. Test tất cả các chức năng
2. Thêm dữ liệu mẫu
3. Chụp screenshots cho báo cáo
4. Viết documentation
5. Chuẩn bị presentation

**Cần hỗ trợ?**
- Check logs tại `$CATALINA_HOME/logs/`
- Google error messages
- Check Stack Overflow
- Xem lại documentation

Chúc bạn thành công! 🚀