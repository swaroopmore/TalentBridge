package com.project.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.project.model.User;
import com.project.util.DBConnection;

@WebServlet("/logAction")
public class LogActionServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {

            HttpSession session = request.getSession(false);

            // ❗ Check session exists
            if (session == null) return;

            User user = (User) session.getAttribute("user");

            // ❗ Check user exists
            if (user == null) return;

            String action = request.getParameter("action");

            Connection con = DBConnection.getConnection();

            String query = "INSERT INTO audit_logs (user_id, action, ip_address, user_agent) VALUES (?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(query);

            ps.setInt(1, user.getUserId());
            ps.setString(2, action != null ? action : "UNKNOWN");
            ps.setString(3, request.getRemoteAddr());
            ps.setString(4, request.getHeader("User-Agent"));

            ps.executeUpdate();

            response.setStatus(HttpServletResponse.SC_OK);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}