

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Registration</title>

    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: Arial, sans-serif;
            display: flex;
            height: 100vh;
            background: #eef3f9;
        }

        /* Left side image panel */
        .left-panel {
            width: 50%;
            background: url('data:image/jpeg;base64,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') no-repeat center center/cover;
            display: flex;
            justify-content: center;
            align-items: center;
            color: white;
            flex-direction: column;
            text-shadow: 0 2px 5px rgba(0,0,0,0.6);
        }

        .left-panel h1 {
            font-size: 38px;
            margin-bottom: 10px;
        }

        .left-panel p {
            font-size: 18px;
        }

        /* Right form panel */
        .right-panel {
            width: 50%;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .reg-box {
            width: 420px;
            background: #ffffff;
            border-radius: 12px;
            padding: 30px;
            box-shadow: 0 0 18px rgba(0,0,0,0.2);
            animation: fadeIn 0.6s ease-in-out;
        }

        h2 {
            text-align: center;
            margin-bottom: 20px;
            color: #1e3c72;
        }

        input {
            width: 100%;
            padding: 12px;
            margin: 12px 0;
            border: 1px solid #aaa;
            border-radius: 6px;
            font-size: 15px;
        }

        button {
            width: 100%;
            padding: 12px;
            background: #2ecc71;
            border: none;
            color: white;
            border-radius: 6px;
            cursor: pointer;
            font-size: 17px;
            font-weight: bold;
            margin-top: 5px;
        }

        button:hover {
            background: #28b765;
        }

        .link {
            text-align: center;
            margin-top: 12px;
        }

        .link a {
            color: #0b3d75;
            text-decoration: none;
            font-weight: bold;
        }

        .link a:hover {
            text-decoration: underline;
        }

        /* Animation */
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to   { opacity: 1; transform: translateY(0); }
        }
    </style>

</head>
<body>

<!-- Left Image Section -->
<div class="left-panel">
    <h1>Bus Booking Portal</h1>
    <p>Fast • Secure • Easy Ticket Booking</p>
</div>

<!-- Right Form Section -->
<div class="right-panel">
    <div class="reg-box">
        <h2>Create Account</h2>

        <form action="RegisterServlet" method="post">
            <input type="text" name="name" placeholder="Full Name" required>
            <input type="email" name="email" placeholder="Email" required>
            <input type="password" name="password" placeholder="Password" required>
            <input type="text" name="phone" placeholder="Phone Number" required>

            <button type="submit">Register</button>
        </form>

        <div class="link">
            <a href="login.jsp">Already have an account? Login</a>
        </div>
    </div>
</div>

</body>
</html>
