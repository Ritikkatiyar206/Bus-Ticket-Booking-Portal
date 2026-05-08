package com.busbookingportal.example;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        String role = request.getParameter("role");
        String email = request.getParameter("email");
        String pass = request.getParameter("password");

        Connection con;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/busbookingportal",
                    "root",
                    "2006"
            );

            // =  ADMIN LOGIN = 
            if (role.equals("admin")) {

                String adminEmail = "admin@gmail.com";
                String adminPass = "admin123";

                if (email.equals(adminEmail) && pass.equals(adminPass)) {

                    // SESSION CREATE  
                    HttpSession session = request.getSession();
                    session.setAttribute("adminEmail", adminEmail);

                    out.println("<script>alert('Admin Login Successful!'); window.location='adminDashboard.jsp';</script>");
                } else {
                    out.println("<script>alert('Invalid Admin Credentials!'); window.location='login.jsp';</script>");
                }
                return;
            }

            //   USER LOGIN 
            String sql = "SELECT * FROM users WHERE email=? AND password=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, email);
            ps.setString(2, pass);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                // Session Create 
                HttpSession session = request.getSession();
                session.setAttribute("id", rs.getInt("id"));
                session.setAttribute("userName", rs.getString("name"));
                session.setAttribute("userEmail", rs.getString("email"));

                out.println("<script>alert('User Login Successful!'); window.location='home.jsp';</script>");
            } else {
                out.println("<script>alert('Invalid Email or Password!'); window.location='login.jsp';</script>");
            }

        } catch (Exception e) {
            e.printStackTrace();
            out.println("<script>alert('Error: " + e.getMessage() + "'); window.location='login.jsp';</script>");
        }
    }
}