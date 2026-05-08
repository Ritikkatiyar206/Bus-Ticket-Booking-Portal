<%
    if (session.getAttribute("adminEmail") == null) {
        response.sendRedirect("admin_login.jsp");
    }
%>

<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
<title>Booked Tickets</title>

<link rel="stylesheet"
 href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>

<style>
 
body {
    margin: 0;
    font-family: "Poppins", sans-serif;
    background: linear-gradient(135deg, #eef2f7, #dde6f3);
    background-attachment: fixed;
}

body::before {
    content: "";
    position: fixed;
    inset: 0;
    background-image: radial-gradient(#cdd9e8 1px, transparent 1px);
    background-size: 16px 16px;
    opacity: .25;
    z-index: -1;
}

/* ----- SIDEBAR ----- */
.sidebar {
    width: 240px;
    height: 100vh;
    background: #0b3d75;
    color: white;
    position: fixed;
    left: 0;
    top: 0;
    padding-top: 25px;
    box-shadow: 3px 0 10px rgba(0,0,0,0.2);
}

.sidebar h2 {
    text-align: center;
    font-size: 22px;
    margin-bottom: 35px;
    letter-spacing: 1px;
    color:red;
}

.sidebar a {
    display: block;
    padding: 14px 22px;
    color: white;
    font-size: 17px;
    text-decoration: none;
    transition: .3s;
    border-left: 4px solid transparent;
}

.sidebar a:hover {
    background: #062c51;
    border-left: 4px solid #3db0ff;
}

/* ----- MAIN ----- */
.main {
    margin-left: 260px;
    padding: 30px;
}

/* ----- CARD ----- */
.container {
    width: 100%;
    background: rgba(255,255,255,0.92);
    backdrop-filter: blur(5px);
    padding: 25px;
    border-radius: 14px;
    box-shadow: 0 8px 25px rgba(0,0,0,0.1);
}

/* ----- HEADING ----- */
h2 {
    text-align: center;
    margin-bottom: 20px;
    color: #0b3d75;
    font-weight: 700;
}

/* ----- TABLE----- */
table {
    width: 100%;
    border-collapse: collapse;
}

th {
    background: #3498db;
    color: white;
    padding: 12px;
    text-transform: uppercase;
}

td {
    padding: 12px;
    color: #333;
}
    .logout-btn {
        background: red !important;
        color: white !important;
        font-weight: bold;
    }

tr:nth-child(even) { background: #f3f7fc; }
tr:hover { background: #eaf3fd; transition: .2s; }

</style>
</head>

<body>

<!-- SIDEBAR -->
<div class="sidebar">
    <h2>BUS BOOKING</h2>

    <a href="admin_dashboard.jsp"><i class="fa fa-home"></i> Dashboard</a>
    <a href="add_bus.jsp"><i class="fa fa-bus"></i> Add New Bus</a>
    <a href="view_bus.jsp"><i class="fa fa-list"></i> View / Update Bus</a>
    <a href="view_tickets.jsp"><i class="fa fa-ticket"></i> Booked Tickets</a>
    <a class="logout-btn" href="LogoutServlet"><i class="fa fa-sign-out"></i> Logout</a>
</div>

<!-- MAIN -->
<div class="main">
<div class="container">

<h2>All Booked Tickets</h2>

<table>
<tr>
    <th>ID</th>
    <th>User</th>
    <th>Bus Name</th>
    <th>From</th>
    <th>To</th>
    <th>Date</th>
    <th>Passengers</th>
</tr>

<%
try{
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/busbookingPortal","root","2006");

    String sql =
       "SELECT b.id, u.name, bus.bus_name, bus.from_city, bus.to_city, bus.date, b.passengers " +
       "FROM bookings b " +
       "JOIN users u ON b.user_id=u.id " +
       "JOIN buses bus ON b.bus_id=bus.id";

    PreparedStatement ps = con.prepareStatement(sql);
    ResultSet rs = ps.executeQuery();

    while(rs.next()){
%>

<tr>
    <td><%=rs.getInt(1)%></td>
    <td><%=rs.getString(2)%></td>
    <td><%=rs.getString(3)%></td>
    <td><%=rs.getString(4)%></td>
    <td><%=rs.getString(5)%></td>
    <td><%=rs.getString(6)%></td>
    <td><%=rs.getInt(7)%></td>
</tr>

<%
    }
} catch(Exception e){ out.print(e); }
%>

</table>

</div>
</div>

</body>
</html>
