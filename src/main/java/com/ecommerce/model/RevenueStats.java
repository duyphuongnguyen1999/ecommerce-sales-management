package com.ecommerce.model;

import java.math.BigDecimal;

public class RevenueStats {
    private int count;
    private BigDecimal revenue;
    private BigDecimal profit;

    public RevenueStats() {}

    public RevenueStats(int count, BigDecimal revenue, BigDecimal profit) {
        this.count = count;
        this.revenue = revenue;
        this.profit = profit;
    }

    public int getCount() {
        return count;
    }

    public void setCount(int count) {
        this.count = count;
    }

    public BigDecimal getRevenue() {
        return revenue;
    }

    public void setRevenue(BigDecimal revenue) {
        this.revenue = revenue;
    }

    public BigDecimal getProfit() {
        return profit;
    }

    public void setProfit(BigDecimal profit) {
        this.profit = profit;
    }
}
