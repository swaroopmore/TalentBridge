package com.project.controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.project.dao.InternshipDAO;
import com.project.dao.StudentDAO;
import com.project.model.Internship;
import com.project.model.User;

@WebServlet("/viewInternships")
public class ViewInternshipsServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {

            HttpSession session = request.getSession();
            User user = (User) session.getAttribute("user");

            // 🔥 DEBUG START
            System.out.println("User ID: " + user.getUserId());

            StudentDAO studentDAO = new StudentDAO();
            int studentId = studentDAO.getStudentIdByUserId(user.getUserId());
            System.out.println("Student ID: " + studentId);

            double cgpa = studentDAO.getStudentCGPA(studentId);
            System.out.println("CGPA: " + cgpa);
            // 🔥 DEBUG END

            // 🚀 TEMP TEST (Uncomment if needed)
            // double cgpa = 8.5;

            InternshipDAO dao = new InternshipDAO();
            List<Internship> list = dao.getEligibleInternships(cgpa);

            System.out.println("Internship list size: " + list.size());

            request.setAttribute("internships", list);
            request.setAttribute("studentId", studentId);

            RequestDispatcher rd = request.getRequestDispatcher("/internships.jsp");
            rd.forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("ERROR: " + e.getMessage());
        }
    }
}