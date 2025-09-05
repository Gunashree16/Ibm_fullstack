<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Reset Password</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #fff8f0; /* Light orange background */
            margin: 0;
            padding: 0;
        }

        .container {
            max-width: 400px;
            margin: 100px auto;
            padding: 30px;
            background-color: #ffffff;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(255, 165, 0, 0.2); /* Orange shadow */
            border: 1px solid #ffd699;
        }

        h2 {
            text-align: center;
            color: #ff8c00; /* Dark orange */
        }

        input[type="password"] {
            width: 100%;
            padding: 12px;
            margin: 10px 0 20px;
            border: 1px solid #ffcc80;
            border-radius: 5px;
            background-color: #fffaf2;
        }

        input[type="submit"] {
            width: 100%;
            background-color: #ff9900;
            color: white;
            padding: 12px;
            border: none;
            border-radius: 5px;
            font-size: 16px;
            cursor: pointer;
        }

        input[type="submit"]:hover {
            background-color: #e68a00;
        }

        .message {
            color: red;
            text-align: center;
            font-size: 14px;
        }

        .success {
            color: green;
        }

    </style>
</head>
<body>

    <div class="container">
        <h2>Reset Password</h2>

        <form action="reset-password" method="post">
            <input type="password" name="newPassword" placeholder="New Password" required />
            <input type="password" name="confirmPassword" placeholder="Confirm Password" required />
            <input type="submit" value="Reset Password" />
        </form>

        <div class="message">
            <% 
                String error = (String) session.getAttribute("resetError");
                String success = (String) session.getAttribute("resetSuccess");

                if (error != null) {
            %>
                <p><%= error %></p>
            <% 
                    session.removeAttribute("resetError");
                } else if (success != null) {
            %>
                <p class="success"><%= success %></p>
            <% 
                    session.removeAttribute("resetSuccess");
                } 
            %>
        </div>
    </div>

</body>
</html>
