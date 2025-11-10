package com.ecommerce.servlet;

import com.ecommerce.dao.StatsDAO;
import com.ecommerce.model.DashboardStats;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;
import java.time.LocalDate;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {

    private StatsDAO statsDAO;

    @Override
    public void init() {
        statsDAO = new StatsDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            // Lấy thống kê tổng quan từ DAO
            DashboardStats stats = statsDAO.getDashboardStats();
            request.setAttribute("stats", stats);

            // Lấy năm hiện tại
            int currentYear = LocalDate.now().getYear();
            request.setAttribute("currentYear", currentYear);

            // Chuyển tiếp sang JSP hiển thị
            request.getRequestDispatcher("/WEB-INF/views/dashboard.jsp").forward(request, response);

        } catch (SQLException e) {
            // Ghi log và ném lỗi ra ngoài cho container xử lý
            e.printStackTrace();
            throw new ServletException("Không thể tải thống kê tổng quan.", e);
        }
    }
}
