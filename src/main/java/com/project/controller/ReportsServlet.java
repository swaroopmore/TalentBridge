package com.project.controller;

import java.io.IOException;
import java.sql.*;
import java.util.*;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.project.util.DBConnection;

@WebServlet("/reports")
public class ReportsServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {

            Connection con = DBConnection.getConnection();

            // 🔥 Report 1: Selected Students per Company
            String r1 = "SELECT c.company_name, COUNT(*) AS total_selected " +
                        "FROM applications a " +
                        "JOIN internships i ON a.internship_id = i.internship_id " +
                        "JOIN companies c ON i.company_id = c.company_id " +
                        "WHERE a.status='SELECTED' " +
                        "GROUP BY c.company_name";

            ResultSet rs1 = con.createStatement().executeQuery(r1);
            List<Map<String, String>> report1 = new ArrayList<>();

            while (rs1.next()) {
                Map<String, String> row = new HashMap<>();
                row.put("company", rs1.getString("company_name"));
                row.put("count", rs1.getString("total_selected"));
                report1.add(row);
            }

            // 🔥 Report 2: Applications per Internship
            String r2 = "SELECT i.role, COUNT(*) AS total_applications " +
                        "FROM applications a " +
                        "JOIN internships i ON a.internship_id = i.internship_id " +
                        "GROUP BY i.role";

            ResultSet rs2 = con.createStatement().executeQuery(r2);
            List<Map<String, String>> report2 = new ArrayList<>();

            while (rs2.next()) {
                Map<String, String> row = new HashMap<>();
                row.put("role", rs2.getString("role"));
                row.put("count", rs2.getString("total_applications"));
                report2.add(row);
            }

            // 🔥 Report 3: Rank List
            String r3 = "SELECT u.name, MAX(ea.score) AS score " +
                    "FROM exam_attempts ea " +
                    "JOIN users u ON ea.user_id = u.user_id " +
                    "GROUP BY ea.user_id ORDER BY score DESC";

            ResultSet rs3 = con.createStatement().executeQuery(r3);
            List<Map<String, String>> report3 = new ArrayList<>();

            while (rs3.next()) {
                Map<String, String> row = new HashMap<>();
                row.put("name", rs3.getString("name"));
                row.put("score", String.valueOf(rs3.getInt("score")));
                report3.add(row);
            }

            // 🔥 Report 4: Suspicious Logs
            String r4 = "SELECT * FROM audit_logs WHERE action='TAB_SWITCH'";
            ResultSet rs4 = con.createStatement().executeQuery(r4);
            List<Map<String, String>> report4 = new ArrayList<>();

            while (rs4.next()) {
                Map<String, String> row = new HashMap<>();
                row.put("user", rs4.getString("user_id"));
                row.put("action", rs4.getString("action"));
                row.put("time", rs4.getString("log_time"));
                report4.add(row);
            }

            // Send to JSP
            request.setAttribute("report1", report1);
            request.setAttribute("report2", report2);
            request.setAttribute("report3", report3);
            request.setAttribute("report4", report4);

            RequestDispatcher rd = request.getRequestDispatcher("reports.jsp");
            rd.forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("ERROR: " + e.getMessage());
        }
    }
}