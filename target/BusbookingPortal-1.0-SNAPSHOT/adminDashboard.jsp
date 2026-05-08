<%
    if (session.getAttribute("adminEmail") == null) {
        response.sendRedirect("login.jsp");
    }
%>

<!DOCTYPE html>
<html>
<head>
<title>Admin Dashboard</title>

<!-- FontAwesome Icons -->
<link rel="stylesheet"
 href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>

<style>
    body {
        margin: 0;
        font-family: Arial, sans-serif;
        background: #eef3fa;
    }

    /* LEFT SIDEBAR */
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
    }

    .sidebar a {
        display: block;
        padding: 15px 20px;
        color: white;
        text-decoration: none;
        font-size: 18px;
    }

    .sidebar a:hover {
        background: #06284d;
        cursor: pointer;
    }

    /* MAIN DASHBOARD AREA */
    .main {
        margin-left: 250px;
        padding: 30px;
    }

    .welcome {
        font-size: 28px;
        font-weight: bold;
        margin-bottom: 20px;
        color: #0b3d75;
    }

    /* card */
    .cards-container {
        display: grid;
        grid-template-columns: repeat(4, 1fr);
        gap: 20px;
        margin-top: 20px;
    }

    .card {
        background: white;
        padding: 25px;
        border-radius: 10px;
        text-align: center;
        box-shadow: 0 0 10px rgba(0,0,0,0.1);
    }

    .card i {
        font-size: 40px;
        margin-bottom: 10px;
    }

    .card-title {
        font-size: 18px;
        margin-top: 10px;
        color: #333;
    }

    .logout-btn {
        background: red !important;
        color: white !important;
        font-weight: bold;
    }

</style>
</head>
<body>

<!-- LEFT SIDEBAR -->
<div class="sidebar">
    <h2>BUS BOOKING</h2>
    <a href="add_bus.jsp"><i class="fa fa-bus"></i> Add New Bus</a>
    <a href="view_bus.jsp"><i class="fa fa-list"></i> View / Update / Delete Bus</a>
    <a href="view_tickets.jsp"><i class="fa fa-ticket"></i> View Booked Tickets</a>
    <a class="logout-btn" href="LogoutServlet"><i class="fa fa-sign-out"></i> Logout</a>
</div>

<!-- MAIN -->
<div class="main">
    <div class="welcome">Welcome Admin</div>

    <!-- Dashboard Cards -->
    <div class="cards-container">

        <div class="card">
            <i class="fa fa-users" style="color:#e63946;"></i>
            <div class="card-title">Customers</div>
        </div>

        <div class="card">
            <i class="fa fa-ticket" style="color:#ffb703;"></i>
            <div class="card-title">Bookings</div>
        </div>

        <div class="card">
            <i class="fa fa-calendar" style="color:#40916c;"></i>
            <div class="card-title">Date</div>
        </div>

        <div class="card">
            <i class="fa fa-user" style="color:#219ebc;"></i>
            <div class="card-title">Account</div>
        </div>

        <div class="card">
            <i class="fa fa-bus" style="color:#2a9d8f;"></i>
            <div class="card-title">Buses</div>
        </div>

        <div class="card">
            <i class="fa fa-th-large" style="color:#457b9d;"></i>
            <div class="card-title">Seats</div>
        </div>

        <div class="card">
            <i class="fa fa-check-circle" style="color:#e63946;"></i>
            <div class="card-title">Availability</div>
        </div>

        <div class="card">
            <i class="fa fa-road" style="color:#fb8500;"></i>
            <div class="card-title">Routes</div>
        </div>

    </div>
</div>

</body>
</html>
