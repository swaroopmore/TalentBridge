package com.project.controller;

import java.io.IOException;
import java.sql.*;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.project.model.User;
import com.project.util.DBConnection;

@WebServlet("/applyInternship")
public class ApplyInternshipServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        Connection con = null;

        try {

            int internshipId = Integer.parseInt(request.getParameter("internshipId"));

            HttpSession session = request.getSession();
            User user = (User) session.getAttribute("user");

            int userId = user.getUserId();

            con = DBConnection.getConnection();

            // 🔥 START TRANSACTION
            con.setAutoCommit(false);

            // 1. Get student_id
            String getStudent = "SELECT student_id FROM students WHERE user_id=?";
            PreparedStatement ps0 = con.prepareStatement(getStudent);
            ps0.setInt(1, userId);

            ResultSet rs0 = ps0.executeQuery();

            int studentId = 0;
            if (rs0.next()) {
                studentId = rs0.getInt("student_id");
            }

            // 2. Check duplicate
            String check = "SELECT * FROM applications WHERE student_id=? AND internship_id=?";
            PreparedStatement ps1 = con.prepareStatement(check);
            ps1.setInt(1, studentId);
            ps1.setInt(2, internshipId);

            ResultSet rs1 = ps1.executeQuery();

            if (rs1.next()) {
                con.rollback();
                response.sendRedirect("viewInternships?msg=duplicate");
                return;
            }

            // 3. Insert into applications
            String insertApp = "INSERT INTO applications (student_id, internship_id) VALUES (?, ?)";
            PreparedStatement ps2 = con.prepareStatement(insertApp, Statement.RETURN_GENERATED_KEYS);

            ps2.setInt(1, studentId);
            ps2.setInt(2, internshipId);

            ps2.executeUpdate();

            ResultSet rs2 = ps2.getGeneratedKeys();
            int applicationId = 0;

            if (rs2.next()) {
                applicationId = rs2.getInt(1);
            }

            // 4. Insert into application_logs
            String logQuery = "INSERT INTO application_logs (application_id, action) VALUES (?, ?)";
            PreparedStatement ps3 = con.prepareStatement(logQuery);

            ps3.setInt(1, applicationId);
            ps3.setString(2, "APPLIED");

            ps3.executeUpdate();

            // 🔥 COMMIT
            con.commit();

            response.sendRedirect("viewInternships?msg=applied");

        } catch (Exception e) {
            try {
                if (con != null) con.rollback();
            } catch (Exception ex) {
                ex.printStackTrace();
            }

            e.printStackTrace();
            response.getWriter().println("ERROR: " + e.getMessage());
        }
    }
}