package com.project.controller;

import java.io.IOException;
import java.sql.*;
import java.util.*;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.project.util.DBConnection;

@WebServlet("/viewApplications")
public class ViewApplicationsServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Map<String, String>> list = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();

            String query = "SELECT u.name, i.role, c.company_name, a.status " +
                           "FROM applications a " +
                           "JOIN students s ON a.student_id = s.student_id " +
                           "JOIN users u ON s.user_id = u.user_id " +
                           "JOIN internships i ON a.internship_id = i.internship_id " +
                           "JOIN companies c ON i.company_id = c.company_id";

            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery(query);

            while (rs.next()) {
                Map<String, String> row = new HashMap<>();
                row.put("name", rs.getString("name"));
                row.put("role", rs.getString("role"));
                row.put("company", rs.getString("company_name"));
                row.put("status", rs.getString("status"));

                list.add(row);
            }

            request.setAttribute("applications", list);

            RequestDispatcher rd = request.getRequestDispatcher("/viewApplications.jsp");
            rd.forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("ERROR: " + e.getMessage());
        }
    }
}