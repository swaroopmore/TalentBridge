package com.project.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.project.util.DBConnection;

@WebServlet("/addInternship")
public class AddInternshipServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {

            int companyId = Integer.parseInt(request.getParameter("companyId"));
            String role = request.getParameter("role");
            double stipend = Double.parseDouble(request.getParameter("stipend"));
            String deadline = request.getParameter("deadline");

            Connection con = DBConnection.getConnection();

            String query = "INSERT INTO internships (company_id, role, stipend, deadline) VALUES (?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(query);

            ps.setInt(1, companyId);
            ps.setString(2, role);
            ps.setDouble(3, stipend);
            ps.setString(4, deadline);

            ps.executeUpdate();

            response.sendRedirect("admin_dashboard.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("ERROR: " + e.getMessage());
        }
    }
}