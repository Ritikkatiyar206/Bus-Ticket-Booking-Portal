<%
String busid = request.getParameter("busid");
%>
<!DOCTYPE html>
<html>
<head>
<title>Book Bus</title>
<style>
body {
    font-family: Arial;
    background: #eef2f3;
    margin: 0;
}

/* Sidebar */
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

/* Main content */
.main {
    margin-left: 350px;
     
    padding: 30px;
}

/* Booking Card */
.booking-card {
    display: flex;
    background: white;
    border-radius: 8px;
    box-shadow: 0 2px 12px rgba(0,0,0,0.2);
    padding: 20px;
    max-width: 700px;
}

/* Left*/
.left-box {
    width: 40%;
    text-align: center;
    padding-right: 20px;
    border-right: 1px solid #ddd;
}

.bus-img {
    width: 100%;
    height: 150px;
    object-fit: cover;
    border-radius: 8px;
}

/* Right: Booking Form */
.right-box {
    width: 60%;
    padding-left: 20px;
}

.right-box h2 {
    color: #0c3c78;
    margin-bottom: 15px;
}

input[type="number"] {
    width: 100%;
    padding: 10px;
    margin: 10px 0 20px 0;
    border-radius: 5px;
    border: 1px solid #aaa;
    font-size: 14px;
}

button {
    background: #0c3c78;
    color: white;
    padding: 10px 20px;
    border: none;
    border-radius: 6px;
    cursor: pointer;
    font-size: 16px;
    transition: 0.3s;
}

button:hover {
    background: #08406f;
}
</style>
</head>
<body>

<!-- Sidebar -->
<div class="sidebar">
    <h2>User Panel</h2>
    <a href="home.jsp"> Home</a>
    <a href="profile.jsp"> My Profile</a>
    <a href="searchBus.jsp" style="background:#084298;"> Search Bus</a>
    <a href="ticketSuccess.jsp"> Ticket History</a>
    <a href="logout.jsp" style="background:#dc3545;"> Logout</a>
</div>

<!-- Main Content -->
<div class="main">
    <div class="booking-card">
        <!-- Bus Image -->
        <div class="left-box">
            <img src=" https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTWWh3wcyk2XDcX8Flnib9QLZC89Ns4z1DMPQ&s" class="bus-img" alt="Bus Image">
        </div>

        <!-- Booking Form -->
        <div class="right-box">
            <h2>Book Your Bus</h2>
            <form action="BookBusServlet" method="post">
                <input type="hidden" name="busid" value="<%= busid %>">

                <label>Number of Passengers:</label>
                <input type="number" name="passengers" min="1" max="10" required>

                <button type="submit">Confirm Booking</button>
            </form>
        </div>
    </div>
</div>

</body>
</html>
