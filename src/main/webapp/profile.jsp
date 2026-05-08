<%@ page import="java.sql.*" %>
<%
Integer id = (Integer) session.getAttribute("id");
if (id == null) {
    response.sendRedirect("login.jsp");
    return;
}

// DB Connection
Class.forName("com.mysql.cj.jdbc.Driver");
Connection con = DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/busBookingPortal",
    "root", "2006");

PreparedStatement ps = con.prepareStatement("SELECT * FROM users WHERE id=?");
ps.setInt(1, id);
ResultSet rs = ps.executeQuery();
rs.next();
%>

<!DOCTYPE html>
<html>
<head>
    <title>My Profile</title>
    <style>
        body {
            margin: 0;
            font-family: Arial;
            background: #eef2f3; 
            display: flex;
        }

        /* Sidebar */
        .sidebar {
            width: 230px;
            background: #0d6efd;
            height: 100vh;
            color: white;
            padding: 20px;
            box-shadow: 2px 0 8px rgba(0,0,0,0.1);
        }
        .sidebar h2 {
            text-align: center;
        }
        .sidebar a {
            display: block;
            padding: 12px;
            margin: 8px 0;
            color: white;
            text-decoration: none;
            border-radius: 6px;
            background: rgba(255,255,255,0.15);
            transition: 0.3s;
        }
        .sidebar a:hover {
            background: rgba(255,255,255,0.3);
        }

        /* Main area */
        .main {
            flex: 1;
            padding: 40px;
        }

        .card {
            background: white;
            width: 500px;
            margin: 60px auto;
            padding: 30px 40px;
            border-radius: 12px;
            box-shadow: 0 4px 16px rgba(0,0,0,0.12);
        }

        .card h2 {
            text-align: center;
            color: #0d6efd;
            margin-bottom: 20px;
        }

        .info {
            font-size: 18px;
            margin: 12px 0;
        }

        .btn {
            display: inline-block;
            margin-top: 25px;
            padding: 12px 20px;
            background: #0d6efd;
            color: white;
            text-decoration: none;
            border-radius: 6px;
            transition: 0.3s;
        }
        .btn:hover {
            background: #084298;
        }
    </style>
</head>

<body>

    <!-- Sidebar -->
    <div class="sidebar">
        <h2>User Panel</h2>
        <a href="home.jsp"> Home</a>
        <a href="profile.jsp" style="background:#084298;"> My Profile</a>
        <a href="home.jsp"> Search Bus</a>
        <a href="ticketHistory.jsp"> Ticket History</a>
        <a href="logout.jsp" style="background:#dc3545;"> Logout</a>
    </div>

    <!-- Main Profile Card -->
    <div class="main">
        <div class="card">
            <h2>My Profile</h2>

            <p class="info"><b>Name:</b> <%= rs.getString("name") %></p>
            <p class="info"><b>Email:</b> <%= rs.getString("email") %></p>
            <p class="info"><b>Phone:</b> <%= rs.getString("phone") %></p>

            <a class="btn" href="editProfile.jsp">Edit Profile</a>
        </div>
    </div>

</body>
</html>
