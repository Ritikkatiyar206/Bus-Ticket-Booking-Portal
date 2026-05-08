
package com.busbookingportal.example;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

/**
 *
 * @author Ritik Katiyar
 */
@WebServlet("/BookBusServlet")
public class BookBusServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws IOException, ServletException {

        int busid = Integer.parseInt(req.getParameter("busid"));
        int passengers = Integer.parseInt(req.getParameter("passengers"));

        HttpSession session = req.getSession();
        int userId = (int) session.getAttribute("id");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/busbookingportal",
                    "root",
                    "2006"
            );

            PreparedStatement p1 = con.prepareStatement("SELECT price FROM buses WHERE id=?");
            p1.setInt(1, busid);
            ResultSet rs = p1.executeQuery();
            rs.next();
            int price = rs.getInt("price");
            int total = price * passengers;
java.sql.Date currentDate = new java.sql.Date(System.currentTimeMillis());
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO bookings(user_id, bus_id, passengers,date, total_price) VALUES(?,?,?,?,?)"
            );
            ps.setInt(1, userId);
            ps.setInt(2, busid);
            ps.setInt(3, passengers);
            ps.setDate(4, currentDate);
            ps.setInt(5, total);
            ps.executeUpdate();

            res.sendRedirect("ticketSuccess.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}

