<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
<title>Available Buses</title>
<style>
body {
    font-family: Arial;
    background-color: #eef2f3;
    margin: 0;
}

/* SIDEBAR */
.sidebar {
    width: 230px;
    background: #0d6efd;
    height: 100vh;
    color: white;
    padding: 20px;
    float: left;
    box-shadow: 2px 0 8px rgba(0,0,0,0.1);
}

.sidebar h2 {
    text-align: center;
    margin-bottom: 20px;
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

/* MAIN  */
.main {
    margin-left: 230px;
    padding: 30px;
}

/* Table  */
table {
    width: 90%;
    margin-left: 70px;
    border-collapse: collapse;
    background: white;
    border-radius: 8px;
    overflow: hidden;
    box-shadow: 0 2px 12px rgba(0,0,0,0.1);
}

th, td {
    padding: 12px 15px;
    text-align: center;
    border-bottom: 1px solid #ddd;
}

th {
    background-color: #0c3c78;
    color: white;
}

tr:hover {
    background-color: #f1f1f1;
}

/* Book Now button */
a.book-btn {
    background-color: #0c3c78;
    color: white;
    padding: 6px 12px;
    border-radius: 6px;
    text-decoration: none;
    transition: 0.3s;
}

a.book-btn:hover {
    background-color: #08406f;
}

 
.bus-img {
    width: 80px;
    height: 50px;
    object-fit: cover;
    border-radius: 4px;
}

h2 {
    color: #0c3c78;
    margin-bottom: 20px;
    margin-left: 30px;
}
</style>
</head>
<body>

<!-- Sidebar -->
<div class="sidebar">
    <h2>User Panel</h2>
    <a href="home.jsp">Home</a>
    <a href="profile.jsp"> My Profile</a>
    <a href="home.jsp" style="background:#084298;"> Search Bus</a>
    <a href="ticketSuccess.jsp"> Ticket History</a>
    <a href="logout.jsp" style="background:#dc3545;"> Logout</a>
</div>

<!-- Main  -->
<div class="main">
    <h2>Available Buses</h2>

    <table>
        <tr>
            <th>Bus Image</th>
            <th>Bus Name</th>
            <th>Time</th>
            <th>Price</th>
            <th>Seats</th>
            <th>Action</th>
        </tr>

        <%
        List<String[]> busList = (List<String[]>) request.getAttribute("busList");

        if(busList != null){
            for(String[] b : busList){
        %>
        <tr>
            <td>
                <img src="<%= b.length > 5 && b[5] != null ? b[5] : " https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS4xpno4z9bO-Y_QLks5HJQ3q2AU1Y-xWKuOw&s" %>" class="bus-img">
            </td>
            <td><%= b[1] %></td>
            <td><%= b[2] %></td>
            <td>?<%= b[3] %></td>
            <td><%= b[4] %></td>
            <td>
                <a href="bookBus.jsp?busid=<%= b[0] %>" class="book-btn">Book Now</a>
            </td>
        </tr>
        <%
            }
        }
        %>

    </table>
</div>

</body>
</html>
