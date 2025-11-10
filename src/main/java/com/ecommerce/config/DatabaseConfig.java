package com.ecommerce.config;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DatabaseConfig {
    // QUAN TRỌNG: Thay đổi các thông tin sau cho đúng với MySQL của bạn
    private static final String HOST = "localhost";  // Hoặc "127.0.0.1"
    private static final String PORT = "3306";       // Port mặc định của MySQL
    private static final String DATABASE = "ecommerce_sales";
    private static final String USERNAME = "root";
    private static final String PASSWORD = "admin";       
    
    // Build connection URL
    private static final String URL = "jdbc:mysql://" + HOST + ":" + PORT + "/" + DATABASE 
            + "?useSSL=false"
            + "&serverTimezone=UTC"
            + "&allowPublicKeyRetrieval=true"
            + "&autoReconnect=true"
            + "&useUnicode=true"
            + "&characterEncoding=UTF-8";
    
    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            System.out.println("✅ MySQL JDBC Driver loaded successfully");
        } catch (ClassNotFoundException e) {
            System.err.println("❌ MySQL JDBC Driver not found!");
            throw new RuntimeException("MySQL JDBC Driver not found", e);
        }
    }
    
    public static Connection getConnection() throws SQLException {
        System.out.println("🔌 Attempting to connect to: " + URL);
        try {
            Connection conn = DriverManager.getConnection(URL, USERNAME, PASSWORD);
            System.out.println("✅ Database connected successfully!");
            return conn;
        } catch (SQLException e) {
            System.err.println("❌ Failed to connect to database!");
            System.err.println("   URL: " + URL);
            System.err.println("   Username: " + USERNAME);
            System.err.println("   Error: " + e.getMessage());
            throw e;
        }
    }
    
    public static void closeConnection(Connection conn) {
        if (conn != null) {
            try {
                conn.close();
                System.out.println("🔒 Connection closed");
            } catch (SQLException e) {
                System.err.println("⚠️ Error closing connection: " + e.getMessage());
            }
        }
    }
    
    // Test connection method
    public static boolean testConnection() {
        try {
            Connection conn = getConnection();
            boolean isValid = conn.isValid(5);
            closeConnection(conn);
            return isValid;
        } catch (SQLException e) {
            System.err.println("❌ Connection test failed: " + e.getMessage());
            return false;
        }
    }
}