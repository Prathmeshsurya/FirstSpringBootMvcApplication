
<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"
    isELIgnored="false"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Management System</title>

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
            font-size: 23px;
            font-weight: 700;
        }

        .hero {
            background: linear-gradient(135deg, #1e40af, #2563eb);
            color: white;
            padding: 55px 20px;
            border-radius: 18px;
            margin-top: 40px;
            text-align: center;
        }

        .hero h1 {
            font-size: 36px;
            font-weight: 700;
        }

        .hero p {
            font-size: 16px;
            color: #dbeafe;
        }

        .section-title {
            font-weight: 700;
            color: #172554;
            margin-top: 45px;
            margin-bottom: 25px;
        }

        .operation-card {
            background: white;
            border: none;
            border-radius: 15px;
            padding: 30px 20px;
            text-align: center;
            height: 100%;
            box-shadow: 0 4px 15px rgba(0,0,0,0.06);
            transition: 0.3s;
        }

        .operation-card:hover {
            transform: translateY(-7px);
            box-shadow: 0 10px 25px rgba(0,0,0,0.12);
        }

        .icon-box {
            width: 65px;
            height: 65px;
            background: #dbeafe;
            color: #2563eb;
            border-radius: 15px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 30px;
            margin: 0 auto 20px;
        }

        .operation-card h5 {
            font-weight: 700;
            color: #1e293b;
        }

        .operation-card p {
            color: #64748b;
            font-size: 14px;
        }

        .operation-card a {
            text-decoration: none;
            display: inline-block;
            margin-top: 12px;
            padding: 9px 22px;
            border-radius: 8px;
            background: #2563eb;
            color: white;
            font-weight: 600;
        }

        .operation-card a:hover {
            background: #1e40af;
        }

        footer {
            margin-top: 65px;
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
            <a class="navbar-brand" href="${pageContext.request.contextPath}/">
                <i class="bi bi-mortarboard-fill"></i>
                Student Management System
            </a>
        </div>
    </nav>

    <div class="container">

        <!-- Welcome Section -->
        <div class="hero">
            <h1>Welcome to Student Management</h1>
            <p>Manage student information easily and efficiently.</p>
        </div>

        <!-- Operations -->
        <h3 class="section-title text-center">
            <i class="bi bi-grid-fill"></i>
            Select an Operation
        </h3>

        <div class="row g-4">

            <!-- Insert Student -->
            <div class="col-md-4">
                <div class="operation-card">
                    <div class="icon-box">
                        <i class="bi bi-person-plus-fill"></i>
                    </div>
                    <h5>Insert Student</h5>
                    <p>Add new student information to the database.</p>

                    <a href="${pageContext.request.contextPath}/insert">
                        Get Started
                    </a>
                </div>
            </div>

            <!-- Display Students -->
            <div class="col-md-4">
                <div class="operation-card">
                    <div class="icon-box">
                        <i class="bi bi-people-fill"></i>
                    </div>
                    <h5>Display Students</h5>
                    <p>View all registered student information.</p>

                    <a href="${pageContext.request.contextPath}/display">
                        View Students
                    </a>
                </div>
            </div>

            <!-- Search Student -->
            <div class="col-md-4">
                <div class="operation-card">
                    <div class="icon-box">
                        <i class="bi bi-search"></i>
                    </div>
                    <h5>Search Student</h5>
                    <p>Find student details using student information.</p>

                    <a href="${pageContext.request.contextPath}/search">
                        Search Now
                    </a>
                </div>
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
