<%@ page import="java.sql.*" %>

<%

    String mode = request.getParameter("mode");

    Integer bookingIdObj =
    (Integer)session.getAttribute("bookingId");

    if(bookingIdObj == null){

        response.sendRedirect("ticketSuccess.jsp");
        return;
    }

    int bookingId = bookingIdObj;

    String userName =
    (String)session.getAttribute("userName");

    String userEmail =
    (String)session.getAttribute("userEmail");

    String busName =
    (String)session.getAttribute("busName");

    String busTime =
    (String)session.getAttribute("busTime");

    Integer passengers =
    (Integer)session.getAttribute("passengers");

    java.sql.Date bookdate =
    (java.sql.Date)session.getAttribute("bookdate");

    Integer totalPrice =
    (Integer)session.getAttribute("totalPrice");

    try{

        Class.forName("com.mysql.cj.jdbc.Driver");

        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/busbookingportal",
            "root",
            "2006"
        );

        PreparedStatement ps = con.prepareStatement(
            "UPDATE bookings SET payment_mode=? WHERE id=?"
        );

        ps.setString(1, mode);

        ps.setInt(2, bookingId);

        ps.executeUpdate();

    }catch(Exception e){

        e.printStackTrace();
    }

%>

<!DOCTYPE html>
<html>
<head>

<title>Payment Confirmed</title>

<style>

body{
    margin:0;
    padding:0;
    background:#eef2f7;
    font-family:Arial;
}

.main{
    width:100%;
    min-height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
}

.ticket{
    width:550px;
    background:white;
    border-radius:18px;
    overflow:hidden;
    box-shadow:0 0 25px rgba(0,0,0,0.2);
}

.header{
    background:#27ae60;
    color:white;
    text-align:center;
    padding:25px;
}

.success{
    background:#d4edda;
    color:#155724;
    text-align:center;
    padding:14px;
    font-size:20px;
    font-weight:bold;
}

.ticket-body{
    padding:25px;
}

table{
    width:100%;
    border-collapse:collapse;
}

td{
    padding:12px;
    border-bottom:1px solid #ddd;
}

.label{
    font-weight:bold;
    width:45%;
}

.confirmed{
    color:green;
    font-weight:bold;
}

.btn-area{
    text-align:center;
    margin-top:25px;
}

.btn{
    padding:12px 22px;
    border:none;
    border-radius:6px;
    color:white;
    cursor:pointer;
    margin:6px;
    font-size:16px;
}

.print{
    background:#8e44ad;
}

.home{
    background:#2980b9;
}

</style>

</head>

<body>

<div class="main">

<div class="ticket">

<div class="header">

<h1>BUS E-TICKET</h1>

</div>

<div class="success">

PAYMENT SUCCESSFULLY CONFIRMED

</div>

<div class="ticket-body">

<table>

<tr>
<td class="label">Booking ID</td>
<td><%= bookingId %></td>
</tr>

<tr>
<td class="label">Passenger Name</td>
<td><%= userName %></td>
</tr>

<tr>
<td class="label">Passenger Email</td>
<td><%= userEmail %></td>
</tr>

<tr>
<td class="label">Bus Name</td>
<td><%= busName %></td>
</tr>

<tr>
<td class="label">Bus Time</td>
<td><%= busTime %></td>
</tr>

<tr>
<td class="label">Journey Date</td>
<td><%= bookdate %></td>
</tr>

<tr>
<td class="label">Passengers</td>
<td><%= passengers %></td>
</tr>

<tr>
<td class="label">Total Fare</td>
<td>? <%= totalPrice %></td>
</tr>

<tr>
<td class="label">Payment Mode</td>
<td><%= mode %></td>
</tr>

<tr>
<td class="label">Ticket Status</td>
<td class="confirmed">CONFIRMED</td>
</tr>

</table>

<div class="btn-area">

<button class="btn print"
onclick="window.print()">
Print Ticket
</button>

<button class="btn home"
onclick="window.location='home.jsp'">
Back To Home
</button>

</div>

</div>

</div>

</div>

</body>
</html>