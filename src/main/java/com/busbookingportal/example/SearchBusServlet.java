/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.busbookingportal.example;

 

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/SearchBusServlet")
public class SearchBusServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String from = req.getParameter("from");
        String to = req.getParameter("to");
        String date = req.getParameter("date");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/busbookingportal",
                    "root",
                    "2006"
            );

            String sql = "SELECT * FROM buses WHERE from_city=? AND to_city=? AND date=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, from);
            ps.setString(2, to);
            ps.setString(3, date);

            ResultSet rs = ps.executeQuery();

            // LIST BANAO
            java.util.List<String[]> list = new java.util.ArrayList<>();

            while (rs.next()) {
                list.add(new String[]{
                        rs.getString("id"),
                        rs.getString("bus_name"),
                        rs.getString("time"),
                        rs.getString("price"),
                        rs.getString("seats")
                });
            }

            req.setAttribute("busList", list);
            req.getRequestDispatcher("searchResult.jsp").forward(req, res);

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
