package com.ecommerce.model;

public class MonthlyRevenue {
    private int month;
    private int productsSold;
    private double totalRevenue;
    private double totalProfit;

    public MonthlyRevenue(int month, int productsSold, double totalRevenue, double totalProfit) {
        this.month = month;
        this.productsSold = productsSold;
        this.totalRevenue = totalRevenue;
        this.totalProfit = totalProfit;
    }

    // Getters
    public int getMonth() {
        return month;
    }

    public int getProductsSold() {
        return productsSold;
    }

    public double getTotalRevenue() {
        return totalRevenue;
    }

    public double getTotalProfit() {
        return totalProfit;
    }
}
