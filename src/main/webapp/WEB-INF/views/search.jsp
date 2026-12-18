
<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"
    isELIgnored="false"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Search Student</title>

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
            max-width: 600px;
            margin: 90px auto;
        }

        .search-card {
            background: white;
            padding: 40px;
            border-radius: 18px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.07);
            text-align: center;
        }

        .search-icon {
            width: 75px;
            height: 75px;
            background: #dbeafe;
            color: #2563eb;
            border-radius: 18px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 35px;
            margin: 0 auto 20px;
        }

        .search-title {
            color: #172554;
            font-weight: 700;
            margin-bottom: 10px;
        }

        .subtitle {
            color: #64748b;
            margin-bottom: 30px;
        }

        .form-label {
            font-weight: 600;
            color: #334155;
            text-align: left;
            display: block;
        }

        .form-control {
            padding: 12px;
            border-radius: 8px;
        }

        .form-control:focus {
            border-color: #2563eb;
            box-shadow: 0 0 0 0.2rem rgba(37,99,235,0.15);
        }

        .btn-search {
            background: #2563eb;
            color: white;
            padding: 11px;
            border-radius: 8px;
            border: none;
            font-weight: 600;
        }

        .btn-search:hover {
            background: #1e40af;
            color: white;
        }

        .btn-home {
            background: #64748b;
            color: white;
            padding: 10px 22px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 600;
        }

        .btn-home:hover {
            background: #475569;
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

    <!-- Search Student Form -->
    <div class="container main-container">

        <div class="search-card">

            <div class="search-icon">
                <i class="bi bi-search"></i>
            </div>

            <h2 class="search-title">
                Search Student
            </h2>

            <p class="subtitle">
                Enter the student ID to find student details.
            </p>

            <form action="${pageContext.request.contextPath}/find"
                  method="get">

                <div class="mb-4 text-start">

                    <label class="form-label">
                        Student ID
                    </label>

                    <input type="number"
                           class="form-control"
                           name="id"
                           placeholder="Enter Student ID"
                           min="1"
                           required>

                </div>

                <button type="submit" class="btn btn-search w-100">
                    <i class="bi bi-search"></i>
                    Search Student
                </button>

            </form>

            <div class="mt-4">
                <a href="${pageContext.request.contextPath}/"
                   class="btn-home">
                    <i class="bi bi-arrow-left"></i>
                    Back to Home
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
