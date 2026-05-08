<!-- login.jsp -->
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bus Login</title>
    <style>
        body {
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            font-family: Arial, sans-serif;
            background: #dfe6ee;
        }
        .login-window {
            width: 380px;
            background: #ffffff;
            border-radius: 10px;
            box-shadow: 0 0 15px rgba(0,0,0,0.2);
            overflow: hidden;
        }
        .top-img {
            width: 100%;
            height: 170px;
            background: url('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSahLNPVVhc4R_EMegsx6_uorc98XGCDR_SdQ&s') no-repeat center/cover;
            border-bottom: 1px solid #ccc;
        }
        .content {
            padding: 20px;
        }
        h3 {
            text-align: center;
            margin-bottom: 20px;
            color: #0b3d75;
        }
        input, select {
            width: 100%;
            padding: 10px;
            margin: 10px 0;
            border: 1px solid #999;
            border-radius: 5px;
        }
        .btn-box {
            display: flex;
            justify-content: space-between;
        }
        button {
            width: 48%;
            padding: 10px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-weight: bold;
        }
        .login-btn { background: #2ecc71; color: white; }
        .close-btn { background: #e74c3c; color: white; }
        button:hover {
            opacity: 0.9;
        }
        .link { text-align: center; margin-top: 10px; }
    </style>
</head>
<body>
<div class="login-window">
    <div class="top-img"></div>
    <div class="content">
        <h3>Bus Ticket Booking System</h3>
        <form action="LoginServlet" method="post">
            <select name="role" required>
                <option value="">Select Role</option>
                <option value="user">User</option>
                <option value="admin">Admin</option>
            </select>
            <input type="text" name="email" placeholder="User Name" required>
            <input type="password" name="password" placeholder="Password" required>
            <div class="btn-box">
                <button class="login-btn" type="submit">Login</button>
                <button class="close-btn" type="reset">Clear</button>
            </div>
        </form>
        <div class="link">
            <a href="register.jsp">Create New Account?</a>
        </div>
    </div>
</div>
</body>
</html>

