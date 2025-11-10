package com.ecommerce.model;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.LocalDateTime;
import java.time.ZoneId;
import java.util.Date;

public class Product {
    private int id;
    private String name;
    private BigDecimal importPrice;
    private BigDecimal salePrice;
    private int quantity;
    private String importLocation;
    private LocalDateTime importDate;
    private LocalDateTime saleDate;
    private String category;
    private String description;
    private String status;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;

    // Constructors
    public Product() {}

    public Product(String name, BigDecimal importPrice, BigDecimal salePrice,
                   int quantity, String importLocation, LocalDateTime importDate,
                   String category, String description) {
        this.name = name;
        this.importPrice = importPrice;
        this.salePrice = salePrice;
        this.quantity = quantity;
        this.importLocation = importLocation;
        this.importDate = importDate;
        this.category = category;
        this.description = description;
        this.status = "in_stock";
    }

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public BigDecimal getImportPrice() { return importPrice; }
    public void setImportPrice(BigDecimal importPrice) { this.importPrice = importPrice; }

    public BigDecimal getSalePrice() { return salePrice; }
    public void setSalePrice(BigDecimal salePrice) { this.salePrice = salePrice; }

    public int getQuantity() { return quantity; }
    public void setQuantity(int quantity) { this.quantity = quantity; }

    public String getImportLocation() { return importLocation; }
    public void setImportLocation(String importLocation) { this.importLocation = importLocation; }

    public LocalDateTime getImportDate() { return importDate; }
    public void setImportDate(LocalDateTime importDate) { this.importDate = importDate; }

    public LocalDateTime getSaleDate() { return saleDate; }
    public void setSaleDate(LocalDateTime saleDate) { this.saleDate = saleDate; }

    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public LocalDateTime getCreatedAt() { return createdAt; }
    public void setCreatedAt(LocalDateTime createdAt) { this.createdAt = createdAt; }

    public LocalDateTime getUpdatedAt() { return updatedAt; }
    public void setUpdatedAt(LocalDateTime updatedAt) { this.updatedAt = updatedAt; }

    // -------- Helper getters for JSP (JSTL fmt:formatDate needs java.util.Date) --------
    public Date getImportDateAsDate() {
        return toDate(importDate);
    }

    public Date getSaleDateAsDate() {
        return toDate(saleDate);
    }

    public Date getCreatedAtAsDate() {
        return toDate(createdAt);
    }

    public Date getUpdatedAtAsDate() {
        return toDate(updatedAt);
    }

    private Date toDate(LocalDateTime ldt) {
        return (ldt == null) ? null
                : Date.from(ldt.atZone(ZoneId.systemDefault()).toInstant());
    }

    // -------- Utility methods --------
    public BigDecimal getProfit() {
        if (salePrice != null && importPrice != null) {
            return salePrice.subtract(importPrice);
        }
        return BigDecimal.ZERO;
    }

    public double getProfitMargin() {
        if (salePrice != null && importPrice != null && salePrice.compareTo(BigDecimal.ZERO) > 0) {
            return getProfit()
                    .divide(salePrice, 4, RoundingMode.HALF_UP)
                    .multiply(BigDecimal.valueOf(100))
                    .doubleValue();
        }
        return 0.0;
    }
}
