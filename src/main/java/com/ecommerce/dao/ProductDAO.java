package com.ecommerce.dao;

import com.ecommerce.config.DatabaseConfig;
import com.ecommerce.model.Product;
import java.sql.*;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

public class ProductDAO {
    
    // Lấy tất cả sản phẩm
    public List<Product> getAllProducts() throws SQLException {
        List<Product> products = new ArrayList<>();
        String sql = "SELECT * FROM products ORDER BY created_at DESC";
        
        try (Connection conn = DatabaseConfig.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                products.add(extractProductFromResultSet(rs));
            }
        }
        return products;
    }
    
    // Lấy sản phẩm theo ID
    public Product getProductById(int id) throws SQLException {
        String sql = "SELECT * FROM products WHERE id = ?";
        
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, id);
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return extractProductFromResultSet(rs);
                }
            }
        }
        return null;
    }
    
    // Thêm sản phẩm mới
    public boolean addProduct(Product product) throws SQLException {
        String sql = "INSERT INTO products (name, import_price, sale_price, quantity, " +
                    "import_location, import_date, category, description, status) " +
                    "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, product.getName());
            pstmt.setBigDecimal(2, product.getImportPrice());
            pstmt.setBigDecimal(3, product.getSalePrice());
            pstmt.setInt(4, product.getQuantity());
            pstmt.setString(5, product.getImportLocation());
            pstmt.setTimestamp(6, Timestamp.valueOf(product.getImportDate()));
            pstmt.setString(7, product.getCategory());
            pstmt.setString(8, product.getDescription());
            pstmt.setString(9, product.getStatus());
            
            return pstmt.executeUpdate() > 0;
        }
    }
    
    // Cập nhật sản phẩm
    public boolean updateProduct(Product product) throws SQLException {
        String sql = "UPDATE products SET name=?, import_price=?, sale_price=?, " +
                    "quantity=?, import_location=?, import_date=?, sale_date=?, " +
                    "category=?, description=?, status=? WHERE id=?";
        
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, product.getName());
            pstmt.setBigDecimal(2, product.getImportPrice());
            pstmt.setBigDecimal(3, product.getSalePrice());
            pstmt.setInt(4, product.getQuantity());
            pstmt.setString(5, product.getImportLocation());
            pstmt.setTimestamp(6, Timestamp.valueOf(product.getImportDate()));
            
            if (product.getSaleDate() != null) {
                pstmt.setTimestamp(7, Timestamp.valueOf(product.getSaleDate()));
            } else {
                pstmt.setNull(7, Types.TIMESTAMP);
            }
            
            pstmt.setString(8, product.getCategory());
            pstmt.setString(9, product.getDescription());
            pstmt.setString(10, product.getStatus());
            pstmt.setInt(11, product.getId());
            
            return pstmt.executeUpdate() > 0;
        }
    }
    
    // Xóa sản phẩm
    public boolean deleteProduct(int id) throws SQLException {
        String sql = "DELETE FROM products WHERE id = ?";
        
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, id);
            return pstmt.executeUpdate() > 0;
        }
    }
    
    // Đánh dấu sản phẩm đã bán
    public boolean markAsSold(int id, LocalDateTime saleDate) throws SQLException {
        String sql = "UPDATE products SET sale_date = ?, status = 'sold' WHERE id = ?";
        
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setTimestamp(1, Timestamp.valueOf(saleDate));
            pstmt.setInt(2, id);
            
            return pstmt.executeUpdate() > 0;
        }
    }
    
    // Tìm kiếm sản phẩm
    public List<Product> searchProducts(String keyword) throws SQLException {
        List<Product> products = new ArrayList<>();
        String sql = "SELECT * FROM products WHERE name LIKE ? OR category LIKE ? " +
                    "ORDER BY created_at DESC";
        
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            String searchPattern = "%" + keyword + "%";
            pstmt.setString(1, searchPattern);
            pstmt.setString(2, searchPattern);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    products.add(extractProductFromResultSet(rs));
                }
            }
        }
        return products;
    }
    
    // Lấy sản phẩm theo trạng thái
    public List<Product> getProductsByStatus(String status) throws SQLException {
        List<Product> products = new ArrayList<>();
        String sql = "SELECT * FROM products WHERE status = ? ORDER BY created_at DESC";
        
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, status);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    products.add(extractProductFromResultSet(rs));
                }
            }
        }
        return products;
    }
    
    // Helper method để extract Product từ ResultSet
    private Product extractProductFromResultSet(ResultSet rs) throws SQLException {
        Product product = new Product();
        product.setId(rs.getInt("id"));
        product.setName(rs.getString("name"));
        product.setImportPrice(rs.getBigDecimal("import_price"));
        product.setSalePrice(rs.getBigDecimal("sale_price"));
        product.setQuantity(rs.getInt("quantity"));
        product.setImportLocation(rs.getString("import_location"));
        
        Timestamp importTimestamp = rs.getTimestamp("import_date");
        if (importTimestamp != null) {
            product.setImportDate(importTimestamp.toLocalDateTime());
        }
        
        Timestamp saleTimestamp = rs.getTimestamp("sale_date");
        if (saleTimestamp != null) {
            product.setSaleDate(saleTimestamp.toLocalDateTime());
        }
        
        product.setCategory(rs.getString("category"));
        product.setDescription(rs.getString("description"));
        product.setStatus(rs.getString("status"));
        
        Timestamp createdTimestamp = rs.getTimestamp("created_at");
        if (createdTimestamp != null) {
            product.setCreatedAt(createdTimestamp.toLocalDateTime());
        }
        
        Timestamp updatedTimestamp = rs.getTimestamp("updated_at");
        if (updatedTimestamp != null) {
            product.setUpdatedAt(updatedTimestamp.toLocalDateTime());
        }
        
        return product;
    }
}