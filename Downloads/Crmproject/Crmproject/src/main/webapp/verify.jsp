<%@ page session="true" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Reset Password</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: #f6e7d7; /* Light brown theme */
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .reset-container {
            background-color: #fffaf3;
            border: 1px solid #d2b48c;
            padding: 30px 40px;
            border-radius: 12px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            text-align: center;
            width: 350px;
        }

        h2 {
            color: #5c4033;
            margin-bottom: 20px;
        }

        input[type="password"] {
            width: 100%;
            padding: 10px;
            border: 1px solid #d2b48c;
            border-radius: 6px;
            margin-bottom: 15px;
            font-size: 16px;
        }

        button {
            background-color: #a0522d;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 6px;
            font-size: 16px;
            cursor: pointer;
        }

        button:hover {
            background-color: #8b4513;
        }

        .error {
            color: red;
            margin-top: 10px;
        }

        .success {
            color: green;
            margin-top: 10px;
        }
    </style>
</head>
<body>
    <div class="reset-container">
        <h2>Reset Your Password</h2>
        <form action="reset-password" method="post">
            <input type="password" name="newPassword" placeholder="New Password" required>
            <input type="password" name="confirmPassword" placeholder="Confirm Password" required>
            <button type="submit">Confirm</button>
        </form>

        <%
            String error = (String) session.getAttribute("resetError");
            if (error != null) {
        %>
            <div class="error"><%= error %></div>
        <%
                session.removeAttribute("resetError");
            }

            String success = (String) session.getAttribute("resetSuccess");
            if (success != null) {
        %>
            <div class="success"><%= success %></div>
            <script>
                setTimeout(() => {
                    window.location.href = "login.jsp";
                }, 2000); // Redirect after 2 seconds
            </script>
        <%
                session.removeAttribute("resetSuccess");
            }
        %>
    </div>
</body>
</html>
