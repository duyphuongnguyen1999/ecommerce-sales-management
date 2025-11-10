package com.ecommerce.servlet;

import com.ecommerce.dao.StatsDAO;
import com.ecommerce.model.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;
import java.time.LocalDate;
import java.util.List;

@WebServlet("/stats")
public class StatsServlet extends HttpServlet {

    private StatsDAO statsDAO;

    @Override
    public void init() {
        statsDAO = new StatsDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        if (action == null) {
            action = "overview";
        }

        try {
            switch (action) {
                case "overview":
                    showOverview(request, response);
                    break;
                case "daily":
                    showDailyStats(request, response);
                    break;
                case "weekly":
                    showWeeklyStats(request, response);
                    break;
                case "monthly":
                    showMonthlyStats(request, response);
                    break;
                case "yearly":
                    showYearlyStats(request, response);
                    break;
                case "topProducts":
                    showTopProducts(request, response);
                    break;
                case "fastest":
                    showFastestProducts(request, response);
                    break;
                default:
                    showOverview(request, response);
                    break;
            }
        } catch (SQLException e) {
            e.printStackTrace();
            throw new ServletException("Lỗi khi truy vấn dữ liệu thống kê.", e);
        }
    }

    // ---------------------------- 1. Tổng quan ----------------------------
    private void showOverview(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {

        DashboardStats stats = statsDAO.getDashboardStats();
        request.setAttribute("stats", stats);

        request.getRequestDispatcher("/WEB-INF/views/stats-overview.jsp").forward(request, response);
    }

    // ---------------------------- 2. Theo ngày ----------------------------
    private void showDailyStats(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {

        String date = request.getParameter("date");
        if (date == null || date.isEmpty()) {
            date = LocalDate.now().toString();
        }

        RevenueStats stats = statsDAO.getDailyRevenue(date);
        request.setAttribute("stats", stats);
        request.setAttribute("date", date);

        request.getRequestDispatcher("/WEB-INF/views/stats-daily.jsp").forward(request, response);
    }

    // ---------------------------- 3. Theo tuần ----------------------------
    private void showWeeklyStats(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {

        LocalDate now = LocalDate.now();
        int year = parseOrDefault(request.getParameter("year"), now.getYear());
        int week = parseOrDefault(request.getParameter("week"), now.getMonthValue());

        RevenueStats stats = statsDAO.getWeeklyRevenue(year, week);
        request.setAttribute("stats", stats);
        request.setAttribute("year", year);
        request.setAttribute("week", week);

        request.getRequestDispatcher("/WEB-INF/views/stats-weekly.jsp").forward(request, response);
    }

    // ---------------------------- 4. Theo tháng ----------------------------
    private void showMonthlyStats(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {

        LocalDate now = LocalDate.now();
        int year = parseOrDefault(request.getParameter("year"), now.getYear());
        int month = parseOrDefault(request.getParameter("month"), now.getMonthValue());

        RevenueStats stats = statsDAO.getMonthlyRevenue(year, month);
        request.setAttribute("stats", stats);
        request.setAttribute("year", year);
        request.setAttribute("month", month);

        request.getRequestDispatcher("/WEB-INF/views/stats-monthly.jsp").forward(request, response);
    }

    // ---------------------------- 5. Theo năm ----------------------------
    private void showYearlyStats(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {

        int year = parseOrDefault(request.getParameter("year"), LocalDate.now().getYear());

        RevenueStats stats = statsDAO.getYearlyRevenue(year);
        request.setAttribute("stats", stats);
        request.setAttribute("year", year);

        // Biểu đồ doanh thu theo tháng (List<MonthlyRevenue> thay ResultSet)
        List<MonthlyRevenue> monthlyChart = statsDAO.getMonthlyRevenueChart(year);
        request.setAttribute("monthlyChart", monthlyChart);

        request.getRequestDispatcher("/WEB-INF/views/stats-yearly.jsp").forward(request, response);
    }

    // ---------------------------- 6. Top sản phẩm ----------------------------
    private void showTopProducts(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {

        int limit = parseOrDefault(request.getParameter("limit"), 10);

        List<TopProductStats> topProducts = statsDAO.getTopSellingProducts(limit);
        List<RevenueByCategory> categoryStats = statsDAO.getRevenueByCategory();

        request.setAttribute("topProducts", topProducts);
        request.setAttribute("categoryStats", categoryStats);

        request.getRequestDispatcher("/WEB-INF/views/stats-top-products.jsp").forward(request, response);
    }

    // ---------------------------- 7. Sản phẩm bán nhanh ----------------------------
    private void showFastestProducts(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {

        int limit = parseOrDefault(request.getParameter("limit"), 10);

        List<FastestProduct> fastestProducts = statsDAO.getFastestSellingProducts(limit);
        request.setAttribute("fastestProducts", fastestProducts);

        request.getRequestDispatcher("/WEB-INF/views/stats-fastest-products.jsp").forward(request, response);
    }

    // ---------------------------- 8. Hàm tiện ích ----------------------------
    private int parseOrDefault(String param, int defaultValue) {
        try {
            return (param != null) ? Integer.parseInt(param) : defaultValue;
        } catch (NumberFormatException e) {
            return defaultValue;
        }
    }
}
