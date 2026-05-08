<%
    if (session.getAttribute("adminEmail") == null) {
        response.sendRedirect("admin_login.jsp");
    }
%>

<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
<title>View Buses</title>

<!-- FONT -->
<link rel="stylesheet"
 href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>

<style>
    body {
        margin: 0;
        font-family: "Poppins", sans-serif;
        background: linear-gradient(135deg, #eef3f8, #dbe7f5);
        background-attachment: fixed;
    }

    body::before {
        content: "";
        position: fixed;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        background-image: radial-gradient(#cdd9e8 1px, transparent 1px);
        background-size: 18px 18px;
        opacity: 0.25;
        z-index: -1;
    }

    /* SIDEBAR */
    .sidebar {
        width: 230px;
        height: 100vh;
        background: #0b3d75;
        color: white;
        position: fixed;
        top: 0;
        left: 0;
        padding-top: 20px;
    }

    .sidebar h2 {
        text-align: center;
        margin-bottom: 30px;
        font-size: 22px;
        letter-spacing: 1px;
    }

    .sidebar a {
        display: block;
        padding: 14px 20px;
        font-size: 17px;
        color: white;
        text-decoration: none;
    }

    .sidebar a:hover {
        background: #06284d;
    }

    /* MAIN   */
    .main {
        margin-left: 250px;
        padding: 20px;
    }

    .container {
        width: 100%;
        background: rgba(255, 255, 255, 0.92);
        padding: 25px;
        border-radius: 12px;
        box-shadow: 0 4px 20px rgba(0,0,0,0.05);
        margin-top: 25px;
    }

    h2 {
        text-align: center;
        margin-bottom: 20px;
        font-weight: 600;
        color: red;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 10px;
    }

    th {
        background: #3498db;
        color: #fff;
        padding: 12px 10px;
        text-transform: uppercase;
    }

    td {
        padding: 12px 10px;
        color: #444;
    }

    tr:nth-child(even) {
        background: #f2f7fb;
    }

    tr:hover {
        background: #e8f1fa;
        transition: 0.2s;
    }

    a.btn {
        padding: 7px 10px;
        background: #e74c3c;
        color: white;
        text-decoration: none;
        border-radius: 6px;
        font-size: 14px;
    }

    a.edit {
        padding: 7px 10px;
        background: #3498db;
        color: white;
        text-decoration: none;
        border-radius: 6px;
        font-size: 14px;
        margin-right: 5px;
    }
       .logout-btn {
        background: red !important;
        color: white !important;
        font-weight: bold;
    }

    a.btn:hover { background: #c0392b; }
    a.edit:hover { background: #217dbb; }

</style>
</head>

<body>

<!-- SIDEBAR -->
<div class="sidebar">
    <h2>BUS BOOKING</h2>

    <a href="adminDashboard.jsp"><i class="fa fa-home"></i> Dashboard</a>
    <a href="add_bus.jsp"><i class="fa fa-bus"></i> Add New Bus</a>
    <a href="view_bus.jsp"><i class="fa fa-list"></i> View / Update Bus</a>
    <a href="view_tickets.jsp"><i class="fa fa-ticket"></i> Booked Tickets</a>
    <a  class="logout-btn" href="LogoutServlet"><i class="fa fa-sign-out"></i> Logout</a>
</div>

<!-- MAIN   -->
<div class="main">
    <div class="container">
        <h2>Bus List</h2>

        <table>
            <tr>
                <th>ID</th>
                <th>Bus Name</th>
                <th>From</th>
                <th>To</th>
                <th>Date</th>
                <th>Action</th>
            </tr>

<%
try{
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/busbookingPortal","root","2006");

    Statement st = con.createStatement();
    ResultSet rs = st.executeQuery("SELECT * FROM buses");

    while(rs.next()){
%>

            <tr>
                <td><%=rs.getInt("id")%></td>
                <td><%=rs.getString("bus_name")%></td>
                <td><%=rs.getString("from_city")%></td>
                <td><%=rs.getString("to_city")%></td>
                <td><%=rs.getString("date")%></td>

                <td>
                    <a class="edit" href="edit_bus.jsp?id=<%=rs.getInt("id")%>">Edit</a>
                    <a class="btn" href="DeleteBusServlet?id=<%=rs.getInt("id")%>">Delete</a>
                </td>
            </tr>

<%
    }
} catch(Exception e){
    out.print(e);
}
%>

        </table>
    </div>
</div>

</body>
</html>
