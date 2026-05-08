<%@ page import="java.sql.*" %>
<%@ page import="jakarta.servlet.http.*, jakarta.servlet.*" %>

<%
    // SESSION CHECK
    if(session == null || session.getAttribute("id") == null){
        response.sendRedirect("login.jsp?msg=Please Login First");
        return;
    }

    int userid = (Integer) session.getAttribute("id");

    String userName = (String) session.getAttribute("userName");
    String userEmail = (String) session.getAttribute("userEmail");

    int bookingId = 0;
    String busName = "";
    String busTime = "";
    int passengers = 0;
    java.sql.Date bookdate = null;
    int totalPrice = 0;

    try{

        Class.forName("com.mysql.cj.jdbc.Driver");

        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/busbookingportal",
            "root",
            "2006"
        );

        PreparedStatement ps = con.prepareStatement(

            "SELECT b.*, bs.bus_name, bs.`time` " +
            "FROM bookings b " +
            "INNER JOIN buses bs ON b.bus_id = bs.id " +
            "WHERE b.user_id=? " +
            "ORDER BY b.id DESC LIMIT 1"

        );

        ps.setInt(1, userid);

        ResultSet rs = ps.executeQuery();

        if(rs.next()){

            bookingId = rs.getInt("id");

            passengers = rs.getInt("passengers");

            bookdate = rs.getDate("date");

            totalPrice = rs.getInt("total_price");

            busName = rs.getString("bus_name");

            busTime = rs.getString("time");
        }

        // STORE DATA IN SESSION

        session.setAttribute("bookingId", bookingId);

        session.setAttribute("busName", busName);

        session.setAttribute("busTime", busTime);

        session.setAttribute("passengers", passengers);

        session.setAttribute("bookdate", bookdate);

        session.setAttribute("totalPrice", totalPrice);

        session.setAttribute("userName", userName);

        session.setAttribute("userEmail", userEmail);

    }catch(Exception e){

        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html>
<head>

<title>Ticket Payment</title>

<style>

body{
    margin:0;
    padding:0;
    font-family:Arial;
    background:#eef2f7;
}

.main{
    width:100%;
    min-height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
}

.ticket-box{
    width:550px;
    background:white;
    border-radius:18px;
    overflow:hidden;
    box-shadow:0 0 25px rgba(0,0,0,0.2);
}

.header{
    background:linear-gradient(45deg,#2980b9,#27ae60);
    color:white;
    text-align:center;
    padding:25px;
}

.header h1{
    margin:0;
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

.pay-section{
    text-align:center;
    margin-top:25px;
}

.pay-btn{
    padding:12px 24px;
    border:none;
    border-radius:7px;
    color:white;
    font-size:16px;
    cursor:pointer;
    margin:8px;
}

.online{
    background:#2980b9;
}

.offline{
    background:#e67e22;
}

.pay-box{
    margin-top:20px;
    padding:20px;
    border:2px dashed #aaa;
    border-radius:10px;
    display:none;
}

.qr{
    width:180px;
    height:180px;
}

.upi{
    background:#f1f1f1;
    padding:10px;
    border-radius:5px;
    margin-top:10px;
    font-weight:bold;
}

input{
    width:90%;
    padding:12px;
    margin-top:15px;
    border:1px solid #ccc;
    border-radius:5px;
    font-size:16px;
}

.confirm-btn{
    margin-top:15px;
    background:#27ae60;
    color:white;
    border:none;
    padding:12px 22px;
    border-radius:6px;
    cursor:pointer;
    font-size:16px;
}

</style>

</head>

<body>

<div class="main">

<div class="ticket-box">

<div class="header">

<h1>BUS E-TICKET</h1>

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

</table>

<div class="pay-section">

<h2>Select Payment Method</h2>

<button class="pay-btn online"
onclick="showOnline()">
Online Payment
</button>

<button class="pay-btn offline"
onclick="offlinePayment()">
Offline Payment
</button>

<div class="pay-box" id="onlineBox">

<h3>Scan QR & Pay</h3>

<img class="qr"
src="https://api.qrserver.com/v1/create-qr-code/?size=180x180&data=upi://pay?pa=ritik@ybl&pn=RitikKatiyar&am=<%= totalPrice %>">

<div class="upi">

UPI ID : ritik@ybl

</div>

<input type="number"
id="amount"
placeholder="Enter Exact Amount">

<br>

<button class="confirm-btn"
onclick="confirmOnline()">
Confirm Payment
</button>

</div>

</div>

</div>

</div>

</div>

<script>

function showOnline(){

    document.getElementById("onlineBox").style.display="block";
}

function confirmOnline(){

    let amt = document.getElementById("amount").value;

    let total = <%= totalPrice %>;

    if(amt == total){

        window.location.href =
        "confirmPayment.jsp?mode=ONLINE";

    }else{

        alert("Please Enter Exact Amount ?" + total);
    }
}

function offlinePayment(){

    window.location.href =
    "confirmPayment.jsp?mode=OFFLINE";
}

</script>

</body>
</html>