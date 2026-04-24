package com.project.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.project.util.DBConnection;

@WebServlet("/updateApplication")
public class UpdateApplicationServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {

            String name = request.getParameter("studentName");
            String role = request.getParameter("role");
            String status = request.getParameter("status");

            Connection con = DBConnection.getConnection();

            String query = "UPDATE applications a " +
                           "JOIN students s ON a.student_id = s.student_id " +
                           "JOIN users u ON s.user_id = u.user_id " +
                           "JOIN internships i ON a.internship_id = i.internship_id " +
                           "SET a.status=? " +
                           "WHERE u.name=? AND i.role=?";

            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, status);
            ps.setString(2, name);
            ps.setString(3, role);

            ps.executeUpdate();

            response.sendRedirect("viewApplications");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("ERROR: " + e.getMessage());
        }
    }
}