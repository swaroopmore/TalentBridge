package com.project.controller;

import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.project.util.DBConnection;

@WebServlet("/submitExam")
public class SubmitExamServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int score = 0;

        try {
            Connection con = DBConnection.getConnection();

            String attemptParam = request.getParameter("attemptId");

            if (attemptParam == null) {
                response.getWriter().println("ERROR: attemptId is NULL");
                return;
            }

            int attemptId = Integer.parseInt(attemptParam);

            System.out.println("Attempt ID: " + attemptId);

            String qQuery = "SELECT question_id FROM questions WHERE exam_id=1";
            PreparedStatement ps = con.prepareStatement(qQuery);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                int qid = rs.getInt("question_id");

                String selected = request.getParameter("q" + qid);

                if (selected != null) {

                    int optionId = Integer.parseInt(selected);

                    String check = "SELECT is_correct FROM options WHERE option_id=?";
                    PreparedStatement ps2 = con.prepareStatement(check);
                    ps2.setInt(1, optionId);

                    ResultSet rs2 = ps2.executeQuery();

                    if (rs2.next() && rs2.getBoolean("is_correct")) {
                        score++;
                    }

                    String insert = "INSERT INTO answers(attempt_id, question_id, selected_option) VALUES(?,?,?) " +
                            "ON DUPLICATE KEY UPDATE selected_option=?";
                    PreparedStatement ps3 = con.prepareStatement(insert);

                    ps3.setInt(1, attemptId);
                    ps3.setInt(2, qid);
                    ps3.setInt(3, optionId);
                    ps3.setInt(4, optionId);

                    ps3.executeUpdate();
                }
            }

            String updateScore = "UPDATE exam_attempts SET score=?, status='SUBMITTED', end_time=NOW() WHERE attempt_id=?";
            PreparedStatement ps4 = con.prepareStatement(updateScore);

            ps4.setInt(1, score);
            ps4.setInt(2, attemptId);
            ps4.executeUpdate();

            request.setAttribute("score", score);

            request.getRequestDispatcher("result.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();

            response.setContentType("text/html");
            response.getWriter().println("<h2>ERROR OCCURRED</h2>");
            response.getWriter().println("<pre>" + e.getMessage() + "</pre>");
        }
    }
}