<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>Admin Register</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #c0e8f9, #a6d8ff);
            height: 100vh;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
        }
        h1.title {
            font-weight: bold;
            font-size: 3rem;
            color: #0353a4;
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
        .register-form {
            flex: 1;
            padding: 40px;
        }
        .register-form h2 {
            font-size: 24px;
            color: #0353a4;
            margin-bottom: 25px;
        }
        .register-form label {
            font-weight: 600;
            margin-bottom: 5px;
            display: block;
            color: #444;
        }
        .register-form input[type="text"],
        .register-form input[type="email"],
        .register-form input[type="password"] {
            width: 100%;
            padding: 12px;
            margin-bottom: 20px;
            border: 1px solid #ccc;
            border-radius: 8px;
            font-size: 16px;
        }
        .register-form button {
            width: 100%;
            background-color: #2196f3;
            color: white;
            border: none;
            padding: 12px;
            font-size: 16px;
            border-radius: 8px;
            cursor: pointer;
            transition: background-color 0.3s;
        }
        .register-form button:hover {
            background-color: #1976d2;
        }
        .register-form .login-link {
            text-align: center;
            margin-top: 15px;
            font-size: 14px;
        }
        .register-form .login-link a {
            color: #0353a4;
            text-decoration: none;
            font-weight: bold;
        }
        .illustration {
            flex: 1;
            background: url('Image/register.jpg') no-repeat center center;
            background-size: 70% auto;
            display: none;
        }
        @media (min-width: 768px) {
            .illustration {
                display: block;
            }
        }
    </style>
</head>
<body>
    <h1 class="title">CRM - Register</h1>

    <div class="container">
        <div class="register-form">
            <h2>Create Admin Account</h2>

            <!-- 👇 MESSAGE BLOCKS REMOVED -->

            <form action="admin-register" method="post">
                <label for="username">Username</label>
                <input type="text" id="username" name="username" required>

                <label for="email">Email</label>
                <input type="email" id="email" name="email" required>

                <label for="password">Password</label>
                <input type="password" id="password" name="password" required>

                <button type="submit"><i class="fas fa-user-plus"></i> Register</button>

                <div class="login-link">
                    Already have an account? <a href="login.jsp">Login here</a>
                </div>
            </form>
        </div>

        <div class="illustration"></div>
    </div>
</body>
</html>
