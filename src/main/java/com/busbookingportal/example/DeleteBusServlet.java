 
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

/**
 *
 * @author  Ritik Katiyar
 */
@WebServlet("/DeleteBusServlet")
public class DeleteBusServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws IOException {
        int id = Integer.parseInt(req.getParameter("id"));
        PrintWriter out = res.getWriter();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con=DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/busbookingPortal","root","2006");

            PreparedStatement ps=con.prepareStatement("DELETE FROM buses WHERE id=?");
            ps.setInt(1,id);
            ps.executeUpdate();

            out.println("<script>alert('Bus Deleted');window.location='view_bus.jsp';</script>");
        }
        catch(Exception e){ out.println(e); }
    }
}

