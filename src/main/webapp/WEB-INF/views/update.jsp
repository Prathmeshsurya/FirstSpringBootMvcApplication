<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Update Student</title>
</head>
<body>

    <h2>Update Student Details</h2>

    <c:if test="${not empty student}">

        <form action="${pageContext.request.contextPath}/update"
              method="post">

            <input type="hidden" name="id" value="${student.id}">

            Name:
            <input type="text" name="name"
                   value="${student.name}" required>
            <br><br>

            Email:
            <input type="email" name="email"
                   value="${student.email}" required>
            <br><br>

            Course:
            <input type="text" name="course"
                   value="${student.course}" required>
            <br><br>

            <input type="submit" value="Update">

        </form>

    </c:if>

    <c:if test="${empty student}">
        <p>Student not found.</p>
    </c:if>

<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"
    isELIgnored="false"%>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Update Student</title>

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

        .btn-update {
            background: #2563eb;
            color: white;
            padding: 11px;
            font-weight: 600;
            border-radius: 8px;
            border: none;
        }

        .btn-update:hover {
            background: #1e40af;
            color: white;
        }

        .btn-back {
            background: #64748b;
            color: white;
            padding: 10px 20px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 600;
        }

        .btn-back:hover {
            background: #475569;
            color: white;
        }

        .not-found {
            text-align: center;
            padding: 35px 15px;
            color: #dc2626;
        }

        .not-found i {
            font-size: 55px;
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

    <!-- Main Container -->
    <div class="container main-container">

        <div class="form-card">

            <h2 class="form-title">
                <i class="bi bi-pencil-square"></i>
                Update Student Details
            </h2>

            <p class="subtitle">
                Modify the student information below.
            </p>

            <c:if test="${not empty student}">

                <form action="${pageContext.request.contextPath}/update"
                      method="post">

                    <!-- Hidden Student ID -->
                    <input type="hidden"
                           name="id"
                           value="${student.id}">

                    <div class="mb-3">
                        <label class="form-label">Student Name</label>

                        <input type="text"
                               class="form-control"
                               name="name"
                               value="${student.name}"
                               placeholder="Enter student name"
                               required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Email Address</label>

                        <input type="email"
                               class="form-control"
                               name="email"
                               value="${student.email}"
                               placeholder="Enter email address"
                               required>
                    </div>

                    <div class="mb-4">
                        <label class="form-label">Course</label>

                        <input type="text"
                               class="form-control"
                               name="course"
                               value="${student.course}"
                               placeholder="Enter course name"
                               required>
                    </div>

                    <button type="submit"
                            class="btn btn-update w-100">

                        <i class="bi bi-check-circle-fill"></i>
                        Update Student

                    </button>

                </form>

            </c:if>

            <!-- Student Not Found -->
            <c:if test="${empty student}">

                <div class="not-found">

                    <i class="bi bi-exclamation-circle"></i>

                    <h4 class="mt-3">
                        Student Not Found!
                    </h4>

                    <p class="text-secondary">
                        The requested student record does not exist.
                    </p>

                </div>

            </c:if>

            <!-- Back to Display -->
            <div class="text-center mt-4">

                <a href="${pageContext.request.contextPath}/display"
                   class="btn-back">

                    <i class="bi bi-arrow-left"></i>
                    Back to Student List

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

    <br>
    <a href="${pageContext.request.contextPath}/display">
        Back to List
    </a>

</body>
</html>