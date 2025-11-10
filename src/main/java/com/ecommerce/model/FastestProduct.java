package com.ecommerce.model;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.Date;
import java.sql.Timestamp;

public class FastestProduct {
    private String name;
    private LocalDateTime importDate;
    private LocalDateTime saleDate;
    private int hoursToSell;
    private BigDecimal profit;

    public FastestProduct(String name, LocalDateTime importDate, LocalDateTime saleDate, int hoursToSell, BigDecimal profit) {
        this.name = name;
        this.importDate = importDate;
        this.saleDate = saleDate;
        this.hoursToSell = hoursToSell;
        this.profit = profit;
    }

    public String getName() { return name; }

    public LocalDateTime getImportDate() { return importDate; }
    public LocalDateTime getSaleDate() { return saleDate; }

    // getter dùng trong JSP
    public Date getImportDateAsDate() {
        return importDate != null ? Timestamp.valueOf(importDate) : null;
    }

    public Date getSaleDateAsDate() {
        return saleDate != null ? Timestamp.valueOf(saleDate) : null;
    }

    public int getHours_to_sell() { return hoursToSell; }
    public BigDecimal getProfit() { return profit; }
}
