package com.ecommerce.model;

import java.math.BigDecimal;

public class DashboardStats {
    private int totalSold;
    private int totalInStock;
    private BigDecimal totalRevenue;
    private BigDecimal totalProfit;

    public DashboardStats() {}

    public DashboardStats(int totalSold, int totalInStock, BigDecimal totalRevenue, BigDecimal totalProfit) {
        this.totalSold = totalSold;
        this.totalInStock = totalInStock;
        this.totalRevenue = totalRevenue;
        this.totalProfit = totalProfit;
    }

    public int getTotalSold() {
        return totalSold;
    }

    public void setTotalSold(int totalSold) {
        this.totalSold = totalSold;
    }

    public int getTotalInStock() {
        return totalInStock;
    }

    public void setTotalInStock(int totalInStock) {
        this.totalInStock = totalInStock;
    }

    public BigDecimal getTotalRevenue() {
        return totalRevenue;
    }

    public void setTotalRevenue(BigDecimal totalRevenue) {
        this.totalRevenue = totalRevenue;
    }

    public BigDecimal getTotalProfit() {
        return totalProfit;
    }

    public void setTotalProfit(BigDecimal totalProfit) {
        this.totalProfit = totalProfit;
    }
}
