package com.project.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.project.dao.UserDAO;
import com.project.model.User;
import com.project.util.DBConnection;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {

            String email = request.getParameter("email");
            String password = request.getParameter("password");

            UserDAO dao = new UserDAO();
            User user = dao.login(email, password);

            if (user != null) {

                HttpSession session = request.getSession();

                // ✅ Store user
                session.setAttribute("user", user);
                session.setAttribute("role", user.getRole());

                // 🔥 AUDIT LOG (LOGIN)
                Connection con = DBConnection.getConnection();

                String logQuery = "INSERT INTO audit_logs (user_id, action, ip_address, user_agent) VALUES (?, ?, ?, ?)";
                PreparedStatement psLog = con.prepareStatement(logQuery);

                psLog.setInt(1, user.getUserId());
                psLog.setString(2, "LOGIN");
                psLog.setString(3, request.getRemoteAddr());
                psLog.setString(4, request.getHeader("User-Agent"));

                psLog.executeUpdate();

                // ✅ Redirect
                if (user.getRole().equals("ADMIN")) {
                    response.sendRedirect(request.getContextPath() + "/admin_dashboard.jsp");
                } else {
                    response.sendRedirect(request.getContextPath() + "/student_dashboard.jsp");
                }

            } else {
                response.sendRedirect("login.jsp?error=1");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("ERROR: " + e.getMessage());
        }
    }
}