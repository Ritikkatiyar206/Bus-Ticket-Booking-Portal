<%
    // Agar user login nahi hai to redirect
    if (session.getAttribute("userName") == null) {
        response.sendRedirect("login.jsp");
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Bus Booking Portal</title>
    <style>
        body {
            margin: 0;
            font-family: Arial;
            background: #f1f1f1;
        }

        /* TOP NAV BAR */
        .topbar {
            background: #2c3e50;
            color: white;
            height: 50px;
            display: flex;
            justify-content: space-between;
            padding: 0 20px;
            align-items: center;
            font-size: 18px;
        }

        .logout-btn {
            background: #e74c3c;
            border: none;
            padding: 6px 12px;
            color: white;
            border-radius: 4px;
            cursor: pointer;
        }

        .logout-btn:hover {
            background: #c0392b;
        }

        /* USER EMAIL + LOGO */
        .user-info {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .user-logo {
            width: 32px;
            height: 32px;
            border-radius: 50%;
            background: white;
            padding: 2px;
        }

        /* LEFT SIDEBAR */
        .sidebar {
            width: 220px;
            background: #0c3c78;
            height: calc(100vh - 50px);
            color: white;
            padding-top: 20px;
            float: left;
        }

        .sidebar h3 {
            text-align: center;
            margin-bottom: 20px;
        }

        .sidebar a {
            display: block;
            color: white;
            padding: 12px 20px;
            text-decoration: none;
            font-size: 16px;
        }

        .sidebar a:hover {
            background: #1357a6;
        }

        /* RIGHT CONTENT */
        .content {
            margin-left: 220px;
            padding: 0px;
        }

        /* SEARCH BOX */
        .search-box {
            width: 40%;
            background: white;
            padding: 20px;
            box-shadow: 0 0 10px #ccc;
            border-radius: 5px;
        }

        label { 
            font-size: 14px; 
            font-weight: bold; 
        }

        select, input {
            width: 100%;
            padding: 7px;
            margin-top: 6px;
            margin-bottom: 15px;
            border: 1px solid #ccc;
            border-radius: 4px;
        }

        .btn {
            background: #2c3e50;
            padding: 10px;
            color: white;
            width: 100%;
            cursor: pointer;
            border: none;
            border-radius: 4px;
            font-size: 16px;
        }

        .btn:hover { 
            background: #1b2938; 
        }

        /* RIGHT IMAGE */
        .right-img {
            width: 55%;
            height: 420px;
            background-image: url('https://gos3.ibcdn.com/img-1713868159.jpg');
            background-size: cover;
            background-position: center;
            border-radius: 5px;
            margin-left: 40px;
        }

        .row {
            display: flex;
            margin-top: 20px;
        }
        
        /* FOOTER */
        .footer {
            width: 100%;
            background: #0c3c78;
            color: white;
            padding: 15px 0;
            text-align: center;
            font-size: 15px;
            box-shadow: 0 -2px 5px rgba(0,0,0,0.3);
            margin-top: 25px;
        }

        .footer a {
            color: #aee2ff;
            text-decoration: none;
            font-weight: bold;
        }

        .footer a:hover {
            color: white;
        }

    </style>
</head>

<body>

    <!-- TOP BAR -->
    <div class="topbar">
        <span>Bus Ticket Booking System</span>

        <span class="user-info">
            <!-- PROFILE LOGO -->
            <img class="user-logo" src="https://cdn-icons-png.flaticon.com/512/149/149071.png">

            <!-- EMAIL FROM SESSION -->
            Welcome, <%= session.getAttribute("userName") %>

            <button class="logout-btn" onclick="location.href='logout.jsp'">Logout</button>
        </span>
    </div>

    <!-- SIDEBAR -->
    <div class="sidebar">
        <h3>Menu</h3>
        <a href="home.jsp">Home</a>
        <a href="profile.jsp">My Profile</a>
         
        <a href="ticketSuccess.jsp">Print Ticket</a>
        <a href="logout.jsp">Logout</a>
    </div>

    <!-- CONTENT AREA -->
    <div class="content">

        <div class="row">

            <!-- SEARCH FORM -->
            <div class="search-box">
                <h2>Book My Bus</h2>

                <form action="SearchBusServlet" method="post">

                    <label>From</label>
                    <select name="from" required>
                        <option value="">Select One</option>
                        <option>Kanpur</option>
                        <option>Lucknow</option>
                        <option>Delhi</option>
                        <option>Mumbai</option>
                    </select>

                    <label>To</label>
                    <select name="to" required>
                        <option value="">Select One</option>
                        <option>Kanpur</option>
                        <option>Lucknow</option>
                        <option>Delhi</option>
                         <option>Jaipur</option>
                        <option>Mumbai</option>
                    </select>

                    <label>Depart On</label>
                    <input type="date" name="date" required>

                    <label>Number of Fair</label>
                    <select name="passengers">
                        <option>1</option>
                        <option>2</option>
                        <option>3</option>
                    </select>

                    <button type="submit" class="btn">Find Buses</button>
                </form>
            </div>

            <!-- IMAGE -->
            <div class="right-img"></div>

        </div>

    </div>
    
    <!-- FOOTER -->
    <div class="footer">
        © 2025 Bus Ticket Booking System | Designed by Ritik Katiyar
    </div>

</body>
</html>
