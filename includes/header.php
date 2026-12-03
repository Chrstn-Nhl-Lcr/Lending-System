<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Lending Management System</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            margin: 0;
            background-color: #f4f6f8;
            color: #171a27;
        }

        nav {
            background-color: #280a97dc;
            padding: 16px 5%;
            display: flex;
            flex-wrap: wrap;
            gap: 22px;
            align-items: center;
        }

        nav a {
            color: white;
            text-decoration: none;
            font-weight: bold;
        }

        nav a:hover {
            color: #bcdcff;
        }

        nav a.logout-link {
            margin-left: auto;
        }

        .container {
            width: 90%;
            max-width: 1200px;
            margin: 30px auto;
        }

        h1, h2, h3 {
            color: #2c3e50;
        }

        .card {
            background: white;
            padding: 22px;
            margin-bottom: 20px;
            border-radius: 10px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.06);
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background: white;
        }

        th, td {
            padding: 10px;
            border: 1px solid #ddd;
            text-align: left;
        }

        th {
            background-color: #2c3e50;
            color: white;
        }

        input, select {
            width: 100%;
            padding: 10px;
            margin-top: 5px;
            margin-bottom: 15px;
        }

        button, .btn {
            display: inline-block;
            background-color: #2c3e50;
            color: white;
            border: none;
            padding: 11px 16px;
            border-radius: 5px;
            text-decoration: none;
            cursor: pointer;
        }

        button:hover, .btn:hover {
            background-color: #1a252f;
            color: white;
        }

        .module-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 20px;
        }

        .module-card {
            background: white;
            padding: 22px;
            border-radius: 10px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.06);
        }

        .module-card h3 {
            margin-top: 0;
        }

        .module-card p {
            line-height: 1.5;
            min-height: 45px;
        }

        .page-subtitle {
            color: #666;
        }

        @media (max-width: 600px) {
            .container {
                width: 94%;
                margin: 20px auto;
            }

            nav {
                gap: 14px;
            }
        }
    </style>
</head>
<body>

<nav>
    <a href="/lending_system/index.php">Dashboard</a>
    <a href="/lending_system/customers/index.php">Customers</a>
    <a href="/lending_system/applications/index.php">Applications</a>
    <a href="/lending_system/logout.php" class="logout-link">Logout</a>
</nav>

<div class="container">