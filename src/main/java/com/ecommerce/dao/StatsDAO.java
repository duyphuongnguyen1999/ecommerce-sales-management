package com.ecommerce.dao;

import com.ecommerce.config.DatabaseConfig;
import com.ecommerce.model.*;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class StatsDAO {
    /**
     * Lấy thống kê tổng quan Dashboard
     */
    public DashboardStats getDashboardStats() throws SQLException {
        String sql =
            "SELECT " +
            "COUNT(CASE WHEN status = 'sold' THEN 1 END) AS total_sold, " +
            "COUNT(CASE WHEN status = 'in_stock' THEN 1 END) AS total_in_stock, " +
            "COALESCE(SUM(CASE WHEN status = 'sold' THEN sale_price - import_price END), 0) AS total_profit, " +
            "COALESCE(SUM(CASE WHEN status = 'sold' THEN sale_price END), 0) AS total_revenue " +
            "FROM products";

        try (Connection conn = DatabaseConfig.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            if (rs.next()) {
                return new DashboardStats(
                    rs.getInt("total_sold"),
                    rs.getInt("total_in_stock"),
                    rs.getBigDecimal("total_revenue"),
                    rs.getBigDecimal("total_profit")
                );
            }
        }
        return new DashboardStats(0, 0, null, null);
    }

    /**
     * Doanh thu theo ngày
     */
    public RevenueStats getDailyRevenue(String date) throws SQLException {
        String sql =
            "SELECT COUNT(*) AS count, " +
            "COALESCE(SUM(sale_price), 0) AS revenue, " +
            "COALESCE(SUM(sale_price - import_price), 0) AS profit " +
            "FROM products " +
            "WHERE DATE(sale_date) = ? AND status = 'sold'";

        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, date);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new RevenueStats(
                        rs.getInt("count"),
                        rs.getBigDecimal("revenue"),
                        rs.getBigDecimal("profit")
                    );
                }
            }
        }
        return new RevenueStats(0, null, null);
    }

    /**
     * Doanh thu theo tuần
     */
    public RevenueStats getWeeklyRevenue(int year, int week) throws SQLException {
        String sql =
            "SELECT COUNT(*) AS count, " +
            "COALESCE(SUM(revenue), 0) AS revenue, " +
            "COALESCE(SUM(profit), 0) AS profit " +
            "FROM revenue_stats " +
            "WHERE year = ? AND week = ?";

        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, year);
            ps.setInt(2, week);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new RevenueStats(
                        rs.getInt("count"),
                        rs.getBigDecimal("revenue"),
                        rs.getBigDecimal("profit")
                    );
                }
            }
        }
        return new RevenueStats(0, null, null);
    }

    /**
     * Doanh thu theo tháng
     */
    public RevenueStats getMonthlyRevenue(int year, int month) throws SQLException {
        String sql =
            "SELECT COUNT(*) AS count, " +
            "COALESCE(SUM(revenue), 0) AS revenue, " +
            "COALESCE(SUM(profit), 0) AS profit " +
            "FROM revenue_stats " +
            "WHERE year = ? AND month = ?";

        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, year);
            ps.setInt(2, month);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new RevenueStats(
                        rs.getInt("count"),
                        rs.getBigDecimal("revenue"),
                        rs.getBigDecimal("profit")
                    );
                }
            }
        }
        return new RevenueStats(0, null, null);
    }

    /**
     * Doanh thu theo năm
     */
    public RevenueStats getYearlyRevenue(int year) throws SQLException {
        String sql =
            "SELECT COUNT(*) AS count, " +
            "COALESCE(SUM(revenue), 0) AS revenue, " +
            "COALESCE(SUM(profit), 0) AS profit " +
            "FROM revenue_stats " +
            "WHERE year = ?";

        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, year);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new RevenueStats(
                        rs.getInt("count"),
                        rs.getBigDecimal("revenue"),
                        rs.getBigDecimal("profit")
                    );
                }
            }
        }
        return new RevenueStats(0, null, null);
    }

    /**
     * Biểu đồ doanh thu theo tháng trong năm
     */
    public List<MonthlyRevenue> getMonthlyRevenueChart(int year) throws SQLException {
        List<MonthlyRevenue> list = new ArrayList<>();

        String sql =
            "SELECT month, " +
            "COALESCE(SUM(revenue), 0) AS revenue, " +
            "COALESCE(SUM(profit), 0) AS profit, " +
            "COUNT(*) AS products_sold " +
            "FROM revenue_stats " +
            "WHERE year = ? " +
            "GROUP BY month " +
            "ORDER BY month";

        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, year);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    MonthlyRevenue row = new MonthlyRevenue(
                        rs.getInt("month"),
                        rs.getInt("products_sold"),
                        rs.getDouble("revenue"),
                        rs.getDouble("profit")
                    );
                    list.add(row);
                }
            }
        }
        return list;
    }

    /**
     * Top sản phẩm bán chạy
     */
    public List<TopProductStats> getTopSellingProducts(int limit) throws SQLException {
        List<TopProductStats> list = new ArrayList<>();

        String sql =
            "SELECT p.name, p.category, " +
            "SUM(rs.revenue) AS total_revenue, " +
            "SUM(rs.profit) AS total_profit " +
            "FROM products p " +
            "JOIN revenue_stats rs ON p.id = rs.product_id " +
            "WHERE p.status = 'sold' " +
            "GROUP BY p.id, p.name, p.category " +
            "ORDER BY total_revenue DESC " +
            "LIMIT ?";

        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, limit);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(new TopProductStats(
                        rs.getString("name"),
                        rs.getString("category"),
                        rs.getDouble("total_revenue"),
                        rs.getDouble("total_profit")
                    ));
                }
            }
        }
        return list;
    }

    /**
     * Sản phẩm bán nhanh nhất
     */
    public List<FastestProduct> getFastestSellingProducts(int limit) throws SQLException {
        List<FastestProduct> list = new ArrayList<>();

        String sql =
            "SELECT name, import_date, sale_date, " +
            "TIMESTAMPDIFF(HOUR, import_date, sale_date) AS hours_to_sell, " +
            "(sale_price - import_price) AS profit " +
            "FROM products " +
            "WHERE status = 'sold' " +
            "ORDER BY hours_to_sell ASC " +
            "LIMIT ?";

        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, limit);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(new FastestProduct(
                        rs.getString("name"),
                        rs.getTimestamp("import_date").toLocalDateTime(),
                        rs.getTimestamp("sale_date").toLocalDateTime(),
                        rs.getInt("hours_to_sell"),
                        rs.getBigDecimal("profit")
                    ));
                }
            }
        }
        return list;
    }

    /**
     * Doanh thu theo danh mục sản phẩm
     */
    public List<RevenueByCategory> getRevenueByCategory() throws SQLException {
        List<RevenueByCategory> list = new ArrayList<>();

        String sql =
            "SELECT p.category, " +
            "COUNT(*) AS products_sold, " +
            "SUM(rs.revenue) AS total_revenue, " +
            "SUM(rs.profit) AS total_profit " +
            "FROM products p " +
            "JOIN revenue_stats rs ON p.id = rs.product_id " +
            "WHERE p.status = 'sold' " +
            "GROUP BY p.category " +
            "ORDER BY total_revenue DESC";

        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                list.add(new RevenueByCategory(
                    rs.getString("category"),
                    rs.getInt("products_sold"),
                    rs.getBigDecimal("total_revenue"),
                    rs.getBigDecimal("total_profit")
                ));
            }
        }
        return list;
    }
}
