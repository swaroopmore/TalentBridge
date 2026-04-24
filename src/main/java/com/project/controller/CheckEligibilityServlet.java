package com.project.controller;

import java.io.IOException;
import java.sql.*;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.project.model.User;
import com.project.util.DBConnection;

@WebServlet("/checkEligibility")
public class CheckEligibilityServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {

            HttpSession session = request.getSession();
            User user = (User) session.getAttribute("user");

            Connection con = DBConnection.getConnection();

            String query = "SELECT a.status FROM applications a " +
                           "JOIN students s ON a.student_id = s.student_id " +
                           "WHERE s.user_id=?";

            PreparedStatement ps = con.prepareStatement(query);
            ps.setInt(1, user.getUserId());

            ResultSet rs = ps.executeQuery();

            boolean eligible = false;

            while (rs.next()) {
                if ("SELECTED".equals(rs.getString("status"))) {
                    eligible = true;
                    break;
                }
            }

            if (eligible) {
                response.sendRedirect("exam.jsp");
            } else {
                response.getWriter().println("❌ You are not eligible for exam");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}