package com.ecommerce.model;

public class TopProductStats {
    private String name;
    private String category;
    private double totalRevenue;
    private double totalProfit;
    
    public TopProductStats() {}

    public TopProductStats(String name, String category, double totalRevenue, double totalProfit) {
        this.name = name;
        this.category = category;
        this.totalRevenue = totalRevenue;
        this.totalProfit = totalProfit;
    }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }

    public double getTotalRevenue() { return totalRevenue; }
    public void setTotalRevenue(double totalRevenue) { this.totalRevenue = totalRevenue; }

    public double getTotalProfit() { return totalProfit; }
    public void setTotalProfit(double totalProfit) { this.totalProfit = totalProfit; }
}
