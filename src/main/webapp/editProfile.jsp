<%@ page import="java.sql.*" %>
<%
Integer id = (Integer) session.getAttribute("id");

if (id == null) {
    response.sendRedirect("login.jsp");
    return;
}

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
<title>Edit Profile</title>

<style>

body {
    margin: 0;
    font-family: Arial;
    background: #eef2f3;
}

/* SIDEBAR */
.sidebar {
    width: 230px;
    background: #0d6efd;
    height: 100vh;
    color: white;
    padding: 20px;
    box-shadow: 2px 0 8px rgba(0,0,0,0.1);
    float: left;
}

.sidebar h2 {
    text-align: center;
    margin-bottom: 20px;
    color:red;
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

/* MAIN CONTENT */
.main {
    margin-left: 230px;
    padding: 30px;
}

/* PROFILE  */
.container {
    display: flex;
    background: white;
    border-radius: 8px;
    box-shadow: 0 0 12px rgba(0,0,0,0.2);
    padding: 20px;
}

/* LEFT PROFILE CARD */
.left-box {
    width: 30%;
    text-align: center;
    padding: 20px;
    border-right: 1px solid #ddd;
}

.profile-img {
    width: 140px;
    height: 140px;
    border-radius: 50%;
    object-fit: cover;
    border: 3px solid #0c3c78;
    margin-bottom: 15px;
}

.username {
    font-size: 20px;
    font-weight: bold;
    color: #0c3c78;
}

/* RIGHT FORM */
.right-box {
    width: 70%;
    padding: 20px 40px;
}

h2 {
    color: #0c3c78;
    margin-bottom: 15px;
}

label {
    font-weight: bold;
    font-size: 14px;
}

input {
    width: 100%;
    padding: 10px;
    margin-top: 6px;
    margin-bottom: 18px;
    border-radius: 5px;
    border: 1px solid #aaa;
    font-size: 14px;
}

.btn {
    background: #0c3c78;
    color: white;
    padding: 10px 18px;
    border: none;
    border-radius: 5px;
    cursor: pointer;
    transition: 0.3s;
    font-size: 16px;
}

.btn:hover {
    background: #09406f;
}

</style>

</head>
<body>

<!-- SIDEBAR -->
<div class="sidebar">
    <h2>User Panel</h2>
    <a href="home.jsp"> Home</a>
    <a href="profile.jsp" style="background:#084298;"> My Profile</a>
    <a href="searchBus.jsp"> Search Bus</a>
    <a href="ticketHistory.jsp"> Ticket History</a>
    <a href="logout.jsp" style="background:#dc3545;"> Logout</a>
</div>

<!-- MAIN CONTENT -->
<div class="main">
    <div class="container">

        <!-- LEFT  -->
        <div class="left-box">
            <img src="https://cdn-icons-png.flaticon.com/512/149/149071.png" class="profile-img">
            <div class="username"><%= rs.getString("name") %></div>
            <p><%= rs.getString("email") %></p>
        </div>

        <!-- right -->
        <div class="right-box">
            <h2>Edit Profile</h2>

            <form action="UpdateProfileServlet" method="post">
                <input type="hidden" name="id" value="<%= id %>">

                <label>Name</label>
                <input type="text" name="name" value="<%= rs.getString("name") %>" required>

                <label>Phone</label>
                <input type="text" name="phone" value="<%= rs.getString("phone") %>" required>

                <label>Password (leave blank to keep old)</label>
                <input type="password" name="password">

                <button type="submit" class="btn">Update Profile</button>
            </form>
        </div>

    </div>
</div>

</body>
</html>
