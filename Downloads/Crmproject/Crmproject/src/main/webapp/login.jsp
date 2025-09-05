<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Admin Login</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <!-- Font Awesome for icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #e0c3fc, #8ec5fc);
            height: 100vh;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
        }

        h1.title {
            font-weight: bold;
            font-size: 3rem;
            color: #333;
            margin-bottom: 30px;
        }

        .container {
            display: flex;
            width: 90%;
            max-width: 900px;
            background-color: #fff;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.15);
        }

        .login-form {
            flex: 1;
            padding: 40px;
        }

        .login-form h2 {
            font-size: 24px;
            color: #333;
            margin-bottom: 25px;
        }

        .login-form label {
            font-weight: 600;
            margin-bottom: 5px;
            display: block;
            color: #555;
        }

        .login-form input[type="text"],
        .login-form input[type="password"] {
            width: 100%;
            padding: 12px;
            margin-bottom: 20px;
            border: 1px solid #ccc;
            border-radius: 8px;
            font-size: 16px;
        }

        .login-form .options {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }

        .login-form .options label {
            display: flex;
            align-items: center;
            font-size: 14px;
        }

        .login-form .options a {
            color: #007bff;
            text-decoration: none;
        }

        .login-form .options a:hover {
            text-decoration: underline;
        }

        .login-form button {
            width: 100%;
            background-color: #6a11cb;
            background-image: linear-gradient(315deg, #6a11cb 0%, #2575fc 74%);
            color: white;
            border: none;
            padding: 12px;
            font-size: 16px;
            border-radius: 8px;
            cursor: pointer;
            transition: background 0.3s;
        }

        .login-form button:hover {
            background-image: linear-gradient(315deg, #5d0ecc 0%, #1e63e5 74%);
        }

        .login-form .signup-link {
            text-align: center;
            margin-top: 15px;
            font-size: 14px;
        }

        .login-form .signup-link a {
            color: #6a11cb;
            text-decoration: none;
            font-weight: bold;
        }

        .illustration {
            flex: 1;
            background: url('Image/loginimage.jpg') no-repeat center center;
            background-size: 70% auto;
            display: none;
        }

        @media (min-width: 768px) {
            .illustration {
                display: block;
            }
        }

        .error-message {
            color: red;
            margin-bottom: 15px;
            font-weight: bold;
        }
    </style>
</head>
<body>
    <h1 class="title">CRM</h1>

    <div class="container">
        <div class="login-form">
            <h2>Sign In to your Admin Account</h2>

            <!-- Error Message from Query Param -->
            <%
                String error = request.getParameter("error");
                if (error != null && !error.isEmpty()) {
            %>
                <div class="error-message"><%= error %></div>
            <%
                }
            %>

            <form action="admin-login" method="post">
                <label for="username">Username</label>
                <input type="text" id="username" name="username" required>

                <label for="password">Password</label>
                <input type="password" id="password" name="password" required>

                <div class="options">
                    <label><input type="checkbox" name="remember"> Remember me</label>
                    <a href="forgot.jsp">Forgot password?</a>
                </div>

                <button type="submit"><i class="fas fa-sign-in-alt"></i> Login</button>

                <div class="signup-link">
                    Not registered yet? <a href="Adminregister.jsp">Create an account</a>
                </div>
            </form>
        </div>

        <div class="illustration"></div>
    </div>
</body>
</html>
