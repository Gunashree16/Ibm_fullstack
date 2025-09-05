<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Admin Dashboard</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        body {
            display: flex;
            min-height: 100vh;
            background: #e6f2e6;
            color: #155724;
        }

        .sidebar {
            width: 250px;
            background-color: #2e7d32; /* dark green */
            display: flex;
            flex-direction: column;
            padding: 20px;
            color: white;
        }

        .sidebar h2 {
            margin-bottom: 40px;
            font-size: 28px;
            font-weight: bold;
            text-align: center;
            letter-spacing: 2px;
            border-bottom: 2px solid #4caf50;
            padding-bottom: 10px;
        }

        .nav-link {
            padding: 15px 20px;
            margin-bottom: 15px;
            border-radius: 8px;
            cursor: pointer;
            font-size: 18px;
            text-decoration: none;
            color: white;
            display: block;
            transition: background-color 0.3s ease;
        }

        .nav-link:hover {
            background-color: #4caf50;
        }

        .signout {
            margin-top: auto;
            padding: 15px 20px;
            background-color: #a5d6a7; /* lighter green */
            color: #2e7d32;
            border-radius: 8px;
            font-weight: bold;
            text-align: center;
            cursor: pointer;
            text-decoration: none;
            transition: background-color 0.3s ease;
        }

        .signout:hover {
            background-color: #81c784;
        }

        .main-content {
            flex-grow: 1;
            padding: 40px;
        }

        .main-content h1 {
            font-size: 32px;
            margin-bottom: 30px;
        }

        .cards {
            display: flex;
            gap: 30px;
        }

        .card {
            background-color: white;
            flex: 1;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 8px 20px rgba(46, 125, 50, 0.2);
            text-align: center;
            font-size: 22px;
            font-weight: 600;
            color: #2e7d32;
            cursor: pointer;
            transition: transform 0.3s ease;
            user-select: none;
        }

        .card:hover {
            transform: translateY(-10px);
            box-shadow: 0 12px 30px rgba(46, 125, 50, 0.35);
        }

    </style>
</head>
<body>

    <div class="sidebar">
        <h2>ADMIN</h2>
        <a href="stock.jsp" class="nav-link">Stock</a>
        <a href="product.jsp" class="nav-link">Product</a>
        <a href="sales.jsp" class="nav-link">Sales</a>
        <a href="logout.jsp" class="signout">Sign Out</a>
    </div>

    <div class="main-content">
        <h1>Welcome, Admin!</h1>

        <div class="cards">
            <div class="card" onclick="location.href='stock.jsp'">Stock</div>
            <div class="card" onclick="location.href='product.jsp'">Product</div>
            <div class="card" onclick="location.href='sales.jsp'">Sales</div>
        </div>
    </div>

</body>
</html>
