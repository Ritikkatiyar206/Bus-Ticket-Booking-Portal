/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.busbookingportal.example;

/**
 *
 * @author  Ritik Katiyar
 */
/*
 * UpdateBusServlet - Update Bus Details
 */
 

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.*;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;

@WebServlet("/UpdateBusServlet")
public class UpdateBusServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        res.setContentType("text/html");
        PrintWriter out = res.getWriter();

        int id = Integer.parseInt(req.getParameter("id"));
        String bus_name = req.getParameter("bus_name");
        String from_city = req.getParameter("from_city");
        String to_city = req.getParameter("to_city");
        String date = req.getParameter("date");
        String time = req.getParameter("time");
        String price = req.getParameter("price");
        String seats = req.getParameter("seats");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/busbookingPortal",
                "root",
                "2006"
            );

            PreparedStatement ps = con.prepareStatement(
                "UPDATE buses SET bus_name=?, from_city=?, to_city=?, date=?, time=?, price=?, seats=? WHERE id=?"
            );
            ps.setString(1, bus_name);
            ps.setString(2, from_city);
            ps.setString(3, to_city);
            ps.setString(4, date);
            ps.setString(5, time);
            ps.setString(6, price);
            ps.setString(7, seats);
            ps.setInt(8, id);

            int i = ps.executeUpdate();

            if (i > 0) {
                out.println("<script>");
                out.println("alert('Bus Updated Successfully!');");
                out.println("window.location='view_bus.jsp';");
                out.println("</script>");
            } else {
                out.println("<script>");
                out.println("alert('Update Failed!');");
                out.println("window.location='view_bus.jsp';");
                out.println("</script>");
            }

        } catch (Exception e) {
            out.println(e);
        }
    }
}

