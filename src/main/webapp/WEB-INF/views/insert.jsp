
<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"
    isELIgnored="false"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Insert Student</title>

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
            margin: 55px auto;
        }

        .form-card {
            background: white;
            padding: 35px;
            border-radius: 16px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.07);
        }

        .form-title {
            color: #172554;
            font-weight: 700;
            text-align: center;
            margin-bottom: 10px;
        }

        .subtitle {
            color: #64748b;
            text-align: center;
            margin-bottom: 30px;
        }

        .form-label {
            font-weight: 600;
            color: #334155;
        }

        .form-control {
            padding: 11px;
            border-radius: 8px;
        }

        .form-control:focus {
            border-color: #2563eb;
            box-shadow: 0 0 0 0.2rem rgba(37,99,235,0.15);
        }

        .btn-insert {
            background: #2563eb;
            color: white;
            padding: 11px;
            font-weight: 600;
            border-radius: 8px;
            border: none;
        }

        .btn-insert:hover {
            background: #1e40af;
            color: white;
        }

        .btn-home {
            background: #64748b;
            color: white;
            padding: 10px 20px;
            border-radius: 8px;
            text-decoration: none;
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

    <!-- Insert Form -->
    <div class="container main-container">

        <div class="form-card">

            <h2 class="form-title">
                <i class="bi bi-person-plus-fill"></i>
                Insert Student Details
            </h2>

            <p class="subtitle">
                Enter the student information below.
            </p>

            <form action="${pageContext.request.contextPath}/save"
                  method="post">

                <div class="mb-3">
                    <label class="form-label">Student Name</label>
                    <input type="text"
                           class="form-control"
                           name="name"
                           placeholder="Enter student name"
                           required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Email Address</label>
                    <input type="email"
                           class="form-control"
                           name="email"
                           placeholder="Enter email address"
                           required>
                </div>

                <div class="mb-4">
                    <label class="form-label">Course</label>
                    <input type="text"
                           class="form-control"
                           name="course"
                           placeholder="Enter course name"
                           required>
                </div>

                <button type="submit"
                        class="btn btn-insert w-100">
                    <i class="bi bi-check-circle-fill"></i>
                    Insert Student
                </button>

            </form>

            <div class="text-center mt-4">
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
