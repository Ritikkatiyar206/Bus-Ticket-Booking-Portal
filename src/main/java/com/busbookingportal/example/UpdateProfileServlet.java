/*
 
package com.busbookingportal.example;

/**
 *
 * @author  Ritik Katiyar
 */
 

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/UpdateProfileServlet")
public class UpdateProfileServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        int id = Integer.parseInt(req.getParameter("id"));
        String name = req.getParameter("name");
        String phone = req.getParameter("phone");
        String pass = req.getParameter("password");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/BusBookingPortal",
                "root", "2006");

            if (pass == null || pass.trim().isEmpty()) {
                PreparedStatement ps = con.prepareStatement(
                        "UPDATE users SET name=?, phone=? WHERE id=?");
                ps.setString(1, name);
                ps.setString(2, phone);
                ps.setInt(3, id);
                ps.executeUpdate();
            } else {
                PreparedStatement ps = con.prepareStatement(
                        "UPDATE users SET name=?, phone=?, password=? WHERE id=?");
                ps.setString(1, name);
                ps.setString(2, phone);
                ps.setString(3, pass);
                ps.setInt(4, id);
                ps.executeUpdate();
            }

            resp.sendRedirect("profile.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            resp.getWriter().println(e);
        }
    }
}

