 
package com.busbookingportal.example;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

 
@WebServlet("/AddBusServlet")
public class AddBusServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException {

        res.setContentType("text/html");
        PrintWriter out = res.getWriter();

        // form se data get karna
        String busName = req.getParameter("bus_name");
        String fromCity = req.getParameter("from_city");
        String toCity = req.getParameter("to_city");
        String date = req.getParameter("date");
        String time = req.getParameter("time");
        String price = req.getParameter("price");
        String seats = req.getParameter("seats");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/busbookingPortal", "root", "2006");
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO buses(bus_name, from_city, to_city, date, time, price, seats) VALUES (?,?,?,?,?,?,?)"
            );

            ps.setString(1, busName);
            ps.setString(2, fromCity);
            ps.setString(3, toCity);
            ps.setString(4, date);
            ps.setString(5, time);
            ps.setString(6, price);
            ps.setString(7, seats);

            int i = ps.executeUpdate();

            if (i > 0) {
                out.println("<script>alert('Bus Added Successfully!'); window.location='add_bus.jsp';</script>");
            }

        } catch (Exception e) {
            out.println("<h3>Error: " + e.getMessage() + "</h3>");
        }
    }
}
