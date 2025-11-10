package com.ecommerce.servlet;

import com.ecommerce.dao.ProductDAO;
import com.ecommerce.model.Product;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.SQLException;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.List;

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
        
        try {
            if (action == null) {
                action = "list";
            }
            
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
                case "markSold":
                    markProductAsSold(request, response);
                    break;
                case "search":
                    searchProducts(request, response);
                    break;
                default:
                    listProducts(request, response);
                    break;
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
        
        try {
            if ("insert".equals(action)) {
                insertProduct(request, response);
            } else if ("update".equals(action)) {
                updateProduct(request, response);
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }
    
    private void listProducts(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        
        String status = request.getParameter("status");
        List<Product> products;
        
        if (status != null && !status.isEmpty()) {
            products = productDAO.getProductsByStatus(status);
        } else {
            products = productDAO.getAllProducts();
        }
        
        request.setAttribute("products", products);
        request.getRequestDispatcher("/WEB-INF/views/products.jsp").forward(request, response);
    }
    
    private void showNewForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/WEB-INF/views/product-form.jsp").forward(request, response);
    }
    
    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        
        int id = Integer.parseInt(request.getParameter("id"));
        Product product = productDAO.getProductById(id);
        
        request.setAttribute("product", product);
        request.getRequestDispatcher("/WEB-INF/views/product-form.jsp").forward(request, response);
    }
    
    private void insertProduct(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        
        String name = request.getParameter("name");
        BigDecimal importPrice = new BigDecimal(request.getParameter("importPrice"));
        BigDecimal salePrice = new BigDecimal(request.getParameter("salePrice"));
        int quantity = Integer.parseInt(request.getParameter("quantity"));
        String importLocation = request.getParameter("importLocation");
        String category = request.getParameter("category");
        String description = request.getParameter("description");
        
        String importDateStr = request.getParameter("importDate");
        LocalDateTime importDate = LocalDateTime.parse(importDateStr);
        
        Product product = new Product(name, importPrice, salePrice, quantity, 
                                     importLocation, importDate, category, description);
        
        productDAO.addProduct(product);
        response.sendRedirect("products?action=list");
    }
    
    private void updateProduct(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        
        int id = Integer.parseInt(request.getParameter("id"));
        String name = request.getParameter("name");
        BigDecimal importPrice = new BigDecimal(request.getParameter("importPrice"));
        BigDecimal salePrice = new BigDecimal(request.getParameter("salePrice"));
        int quantity = Integer.parseInt(request.getParameter("quantity"));
        String importLocation = request.getParameter("importLocation");
        String category = request.getParameter("category");
        String description = request.getParameter("description");
        String status = request.getParameter("status");
        
        String importDateStr = request.getParameter("importDate");
        LocalDateTime importDate = LocalDateTime.parse(importDateStr);
        
        Product product = new Product(name, importPrice, salePrice, quantity, 
                                     importLocation, importDate, category, description);
        product.setId(id);
        product.setStatus(status != null ? status : "in_stock");
        
        String saleDateStr = request.getParameter("saleDate");
        if (saleDateStr != null && !saleDateStr.isEmpty()) {
            product.setSaleDate(LocalDateTime.parse(saleDateStr));
        }
        
        productDAO.updateProduct(product);
        response.sendRedirect("products?action=list");
    }
    
    private void deleteProduct(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        
        int id = Integer.parseInt(request.getParameter("id"));
        productDAO.deleteProduct(id);
        response.sendRedirect("products?action=list");
    }
    
    private void markProductAsSold(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        
        int id = Integer.parseInt(request.getParameter("id"));
        LocalDateTime saleDate = LocalDateTime.now();
        
        productDAO.markAsSold(id, saleDate);
        response.sendRedirect("products?action=list");
    }
    
    private void searchProducts(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        
        String keyword = request.getParameter("keyword");
        List<Product> products = productDAO.searchProducts(keyword);
        
        request.setAttribute("products", products);
        request.setAttribute("keyword", keyword);
        request.getRequestDispatcher("/WEB-INF/views/products.jsp").forward(request, response);
    }
}