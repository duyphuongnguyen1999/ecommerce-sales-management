package com.ecommerce.model;

import java.math.BigDecimal;

public class RevenueByCategory {
    private String category;
    private int productsSold;
    private BigDecimal totalRevenue;
    private BigDecimal totalProfit;

    public RevenueByCategory(String category, int productsSold, BigDecimal totalRevenue, BigDecimal totalProfit) {
        this.category = category;
        this.productsSold = productsSold;
        this.totalRevenue = totalRevenue;
        this.totalProfit = totalProfit;
    }

    public String getCategory() { return category; }
    public int getProductsSold() { return productsSold; }
    public BigDecimal getTotalRevenue() { return totalRevenue; }
    public BigDecimal getTotalProfit() { return totalProfit; }
}
