package com.project.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.project.model.Internship;
import com.project.util.DBConnection;

public class InternshipDAO {

    // ✅ Get internships based on CGPA eligibility
    public List<Internship> getEligibleInternships(double cgpa) {

        List<Internship> list = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();

            String query = "SELECT i.internship_id, c.company_name, i.role, i.stipend, i.deadline " +
                           "FROM internships i " +
                           "JOIN companies c ON i.company_id = c.company_id " +
                           "WHERE c.eligibility_cgpa <= ?";

            PreparedStatement ps = con.prepareStatement(query);
            ps.setDouble(1, cgpa);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Internship i = new Internship();

                i.setInternshipId(rs.getInt("internship_id"));
                i.setCompanyName(rs.getString("company_name"));
                i.setRole(rs.getString("role"));
                i.setStipend(rs.getDouble("stipend"));
                i.setDeadline(rs.getString("deadline"));

                list.add(i);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
}