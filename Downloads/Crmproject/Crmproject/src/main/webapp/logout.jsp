<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<%
    session.invalidate(); // End session
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Logging Out...</title>
    <meta http-equiv="refresh" content="2;URL=login.jsp"> <!-- Redirect after 2 seconds -->
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #fcd5ce, #f8c0c8);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .logout-container {
            background-color: #fff;
            padding: 40px 60px;
            border-radius: 15px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
            text-align: center;
        }

        .logout-container h1 {
            color: #c0392b;
            font-size: 28px;
            margin-bottom: 15px;
        }

        .logout-container p {
            font-size: 16px;
            color: #555;
        }

        .logout-container i {
            font-size: 40px;
            color: #e74c3c;
            margin-bottom: 15px;
        }
    </style>
</head>
<body>
    <div class="logout-container">
        <i class="fas fa-sign-out-alt"></i>
        <h1>You have been logged out</h1>
        <p>Redirecting to login page...</p>
    </div>
</body>
</html>
