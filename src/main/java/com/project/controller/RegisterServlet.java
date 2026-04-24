package com.project.controller;

import java.io.IOException;
import java.sql.*;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.project.util.DBConnection;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        Connection con = null;

        try {

            String name = request.getParameter("name");
            String email = request.getParameter("email");
            String password = request.getParameter("password");
            String course = request.getParameter("course");
            double cgpa = Double.parseDouble(request.getParameter("cgpa"));
            String phone = request.getParameter("phone");

            con = DBConnection.getConnection();

            // 🔥 TRANSACTION START
            con.setAutoCommit(false);

            // 1. Insert into users
            String userQuery = "INSERT INTO users (name, email, password, role) VALUES (?, ?, ?, 'STUDENT')";
            PreparedStatement ps1 = con.prepareStatement(userQuery, Statement.RETURN_GENERATED_KEYS);

            ps1.setString(1, name);
            ps1.setString(2, email);
            ps1.setString(3, password);

            ps1.executeUpdate();

            ResultSet rs = ps1.getGeneratedKeys();
            int userId = 0;

            if (rs.next()) {
                userId = rs.getInt(1);
            }

            // 2. Insert into students
            String studentQuery = "INSERT INTO students (user_id, course, cgpa, phone) VALUES (?, ?, ?, ?)";
            PreparedStatement ps2 = con.prepareStatement(studentQuery);

            ps2.setInt(1, userId);
            ps2.setString(2, course);
            ps2.setDouble(3, cgpa);
            ps2.setString(4, phone);

            ps2.executeUpdate();

            // 🔥 COMMIT
            con.commit();

            response.sendRedirect("login.jsp");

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