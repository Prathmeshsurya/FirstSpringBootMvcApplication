
<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"
    isELIgnored="false"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Management - Status</title>

    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <!-- Bootstrap Icons -->
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

    <style>
        body {
            background: #f4f7fb;
            font-family: 'Segoe UI', sans-serif;
        }

        .navbar {
            background: #172554;
            padding: 18px 0;
        }

        .navbar-brand {
            color: white;
            font-size: 22px;
            font-weight: 700;
        }

        .main-container {
            max-width: 650px;
            margin: 100px auto;
        }

        .status-card {
            background: white;
            padding: 45px 35px;
            border-radius: 18px;
            text-align: center;
            box-shadow: 0 5px 20px rgba(0,0,0,0.07);
        }

        .success-icon {
            font-size: 65px;
            color: #16a34a;
            margin-bottom: 20px;
        }

        .status-card h2 {
            color: #172554;
            font-weight: 700;
            margin-bottom: 15px;
        }

        .status-card p {
            color: #64748b;
            margin-bottom: 30px;
        }

        .btn-home {
            background: #2563eb;
            color: white;
            padding: 11px 25px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 600;
        }

        .btn-home:hover {
            background: #1e40af;
            color: white;
        }

        .btn-display {
            background: #16a34a;
            color: white;
            padding: 11px 25px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 600;
        }

        .btn-display:hover {
            background: #15803d;
            color: white;
        }

        footer {
            margin-top: 60px;
            background: #172554;
            color: #cbd5e1;
            padding: 18px;
            text-align: center;
        }
    </style>
</head>

<body>

    <!-- Navbar -->
    <nav class="navbar">
        <div class="container">
            <a class="navbar-brand"
               href="${pageContext.request.contextPath}/">
                <i class="bi bi-mortarboard-fill"></i>
                Student Management System
            </a>
        </div>
    </nav>

    <!-- Status Message -->
    <div class="container main-container">

        <div class="status-card">

            <div class="success-icon">
                <i class="bi bi-check-circle-fill"></i>
            </div>

            <h2>${message}</h2>

            <p>
                Your request has been processed.
            </p>

            <div class="d-flex justify-content-center flex-wrap gap-3">

                <a href="${pageContext.request.contextPath}/"
                   class="btn-home">
                    <i class="bi bi-house-fill"></i>
                    Go to Home
                </a>

                <a href="${pageContext.request.contextPath}/display"
                   class="btn-display">
                    <i class="bi bi-people-fill"></i>
                    View Students
                </a>

            </div>

        </div>

    </div>

    <!-- Footer -->
    <footer>
        <p class="mb-0">
            &copy; 2026 Student Management System | All Rights Reserved
        </p>
    </footer>

</body>
</html>
