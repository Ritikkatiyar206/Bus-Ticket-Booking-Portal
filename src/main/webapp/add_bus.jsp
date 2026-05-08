<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>

<head>
    <title>Add Bus</title>
    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #eef3fb;
        }
          /* SIDEBAR */
        .sidebar {
            width: 260px;
            height: 100vh;
            position: fixed;
            left: 0;
            top: 0;
            background: #05376b;
            color: white;
            display: flex;
            flex-direction: column;
            padding-top: 20px;
        }

        .sidebar h2 {
            text-align: center;
            margin-bottom: 30px;
            font-size: 22px;
        }

        .sidebar a {
            padding: 14px 25px;
            color: white;
            text-decoration: none;
            font-size: 17px;
        }

        .sidebar a:hover {
            background: #0a4a8a;
        }

        /* Logout bottom me fix */
        .logout {
            
            background: #e63946;
        }
        /*  MAIN CONTENT  */
        .main {
            margin-left: 260px;
            padding: 40px;
        }

        .box {
            background: white;
            width: 95%;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0px 0px 12px rgba(0, 0, 0, 0.15);
        }

        .box h2 {
            margin-top: 0;
            font-size: 26px;
            color: #05376b;
        }

        /*  COLUMN FORM  */
        .form-grid {
            display: grid;
            grid-template-columns: repeat(2, 48%);
            justify-content: space-between;
            gap: 25px 20px;
            margin-top: 20px;
        }

        .form-group label {
            font-weight: bold;
            margin-bottom: 5px;
            display: block;
            font-size: 15px;
        }

        .form-group input {
            width: 100%;
            padding: 12px;
            border: 1px solid #bbb;
            border-radius: 6px;
            font-size: 16px;
        }

        /* submit  */
        .full-btn {
            grid-column: span 2;
        }

        button {
            width: 100%;
            padding: 14px;
            background: #27ae60;
            color: white;
            border: none;
            font-size: 18px;
            border-radius: 6px;
            cursor: pointer;
        }

        button:hover {
            opacity: 0.9;
        }
    </style>

</head>

<body>

    <!-- ------------------- SIDEBAR ------------------- -->
    <div class="sidebar">

        <h2>BUS BOOKING</h2>

        <a href="add_bus.jsp">🚌 Add New Bus</a>
        <a href="view_bus.jsp">📋 View / Update / Delete Bus</a>
        <a href="view_tickets.jsp">🎫 View Booked Tickets</a>

        <a href="LogoutServlet" class="logout">↪ Logout</a>
    </div>


    <!-- ------------------- MAIN CONTENT ------------------- -->
    <div class="main">

        <div class="box">
            <h2>Add Bus</h2>

            <form action="AddBusServlet" method="post" class="form-grid">

                <div class="form-group">
                    <label>Bus Name:</label>
                    <input type="text" name="bus_name" required>
                </div>

                <div class="form-group">
                    <label>From City:</label>
                    <input type="text" name="from_city" required>
                </div>

                <div class="form-group">
                    <label>To City:</label>
                    <input type="text" name="to_city" required>
                </div>

                <div class="form-group">
                    <label>Date:</label>
                    <input type="date" name="date" required>
                </div>

                <div class="form-group">
                    <label>Time:</label>
                    <input type="time" name="time" required>
                </div>

                <div class="form-group">
                    <label>Price:</label>
                    <input type="number" name="price" required>
                </div>

                <div class="form-group">
                    <label>Seats:</label>
                    <input type="number" name="seats" required>
                </div>

                <div class="full-btn">
                    <button type="submit">Add Bus</button>
                </div>

            </form>
        </div>

    </div>

</body>

</html>
