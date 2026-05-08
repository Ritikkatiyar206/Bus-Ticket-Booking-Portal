 <%@ page import="java.sql.*" %>
<%
    // Check admin login
    if (session.getAttribute("adminEmail") == null) {
        response.sendRedirect("admin_login.jsp");
        return;
    }

    int id = Integer.parseInt(request.getParameter("id"));
    String bus_name="", from_city="", to_city="", date="", time="", price="", seats="";

    try{
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/busbookingPortal","root","2006");

        PreparedStatement ps = con.prepareStatement(
            "SELECT * FROM buses WHERE id=?");
        ps.setInt(1, id);

        ResultSet rs = ps.executeQuery();
        if(rs.next()){
            bus_name = rs.getString("bus_name");
            from_city = rs.getString("from_city");
            to_city = rs.getString("to_city");
            date = rs.getString("date");
            time = rs.getString("time");
            price = rs.getString("price");
            seats = rs.getString("seats");
        }
    }catch(Exception e){
        out.print(e);
    }
%>

<!DOCTYPE html>
<html>
<head>
<title>Edit Bus</title>
<style>
body{
    font-family: Arial;
    background: #f2f2f2;
}
.container{
    width: 40%;
    margin: 50px auto;
    background: white;
    padding: 25px;
    border-radius: 8px;
    box-shadow: 0px 0px 10px #ccc;
}
input, select{
    width: 100%;
    padding: 10px;
    margin: 8px 0;
    border: 1px solid #aaa;
    border-radius: 5px;
}
button{
    background: #3498db;
    padding: 10px 15px;
    color: white;
    border: none;
    border-radius: 5px;
    cursor: pointer;
}
button:hover{
    background: #217dbb;
}
</style>
</head>
<body>

<div class="container">
    <h2>Edit Bus Details</h2>

    <form action="UpdateBusServlet" method="post">

        <input type="hidden" name="id" value="<%=id%>">

        <label>Bus Name</label>
        <input type="text" name="bus_name" value="<%=bus_name%>" required>

        <label>From City</label>
        <input type="text" name="from_city" value="<%=from_city%>" required>

        <label>To City</label>
        <input type="text" name="to_city" value="<%=to_city%>" required>

        <label>Date</label>
        <input type="date" name="date" value="<%=date%>" required>

        <label>Time</label>
        <input type="text" name="time" value="<%=time%>" required>

        <label>Price</label>
        <input type="number" name="price" value="<%=price%>" required>

        <label>Total Seats</label>
        <input type="number" name="seats" value="<%=seats%>" required>

        <button type="submit">Update Bus</button>

    </form>
</div>

</body>
</html>
