package com.project.dao;

import java.sql.*;
import com.project.util.DBConnection;

public class StudentDAO {

    public int getStudentIdByUserId(int userId) {
        int studentId = -1;

        try {
            Connection con = DBConnection.getConnection();

            String query = "SELECT student_id FROM students WHERE user_id=?";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setInt(1, userId);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                studentId = rs.getInt("student_id");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return studentId;
    }

    public double getStudentCGPA(int studentId) {
        double cgpa = 0;

        try {
            Connection con = DBConnection.getConnection();

            String query = "SELECT cgpa FROM students WHERE student_id=?";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setInt(1, studentId);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                cgpa = rs.getDouble("cgpa");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return cgpa;
    }
}