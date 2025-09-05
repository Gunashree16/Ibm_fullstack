<%@ page session="true" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>OTP Verification</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: #f6e7d7; /* Light brown background */
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .otp-container {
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

        input[type="text"] {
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
    </style>
</head>
<body>
    <div class="otp-container">
        <h2>Enter OTP sent to your email</h2>
        <form action="verify-forgot-otp" method="post">
            <input type="text" name="otp" placeholder="Enter OTP" required/>
            <button type="submit">Verify OTP</button>
        </form>

        <%
            String otpError = (String) session.getAttribute("otpError");
            if (otpError != null) {
        %>
            <div class="error"><%= otpError %></div>
        <%
                session.removeAttribute("otpError");
            }
        %>
    </div>
</body>
</html>
