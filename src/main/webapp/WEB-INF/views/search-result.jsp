
<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"
    isELIgnored="false" %>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Search Result</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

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

        .navbar-brand:hover {
            color: white;
        }

        .main-container {
            max-width: 650px;
            margin: 75px auto;
        }

        .result-card {
            background: white;
            padding: 35px;
            border-radius: 18px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.07);
        }

        .page-title {
            color: #172554;
            font-weight: 700;
            text-align: center;
            margin-bottom: 30px;
        }

        .success-icon {
            font-size: 55px;
            color: #16a34a;
            text-align: center;
            margin-bottom: 15px;
        }

        .detail-row {
            padding: 15px;
            border-bottom: 1px solid #e2e8f0;
            display: flex;
            justify-content: space-between;
            gap: 15px;
        }

        .detail-label {
            font-weight: 600;
            color: #475569;
        }

        .detail-value {
            color: #172554;
            font-weight: 500;
            text-align: right;
            overflow-wrap: anywhere;
        }

        .not-found {
            text-align: center;
            padding: 25px;
            color: #dc2626;
        }

        .not-found i {
            font-size: 55px;
        }

        .btn-search, .btn-home {
            color: white;
            padding: 10px 22px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 600;
        }

        .btn-search {
            background: #2563eb;
        }

        .btn-search:hover {
            background: #1e40af;
            color: white;
        }

        .btn-home {
            background: #64748b;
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

        @media (max-width: 576px) {
            .result-card {
                padding: 22px;
            }

            .main-container {
                margin: 35px auto;
            }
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

    <!-- Search Result -->
    <div class="container main-container">
        <div class="result-card">

            <h2 class="page-title">
                <i class="bi bi-search"></i>
                Search Result
            </h2>

            
<c:choose>

    <c:when test="${not empty student}">

        <div class="success-icon">
            <i class="bi bi-check-circle-fill"></i>
        </div>

        <h5 class="text-center text-success mb-4">
            Student Found Successfully!
        </h5>

        <div class="detail-row">
            <span class="detail-label">Student ID</span>
            <span class="detail-value">${student.id}</span>
        </div>

        <div class="detail-row">
            <span class="detail-label">Name</span>
            <span class="detail-value">${student.name}</span>
        </div>

        <div class="detail-row">
            <span class="detail-label">Email</span>
            <span class="detail-value">${student.email}</span>
        </div>

        <div class="detail-row">
            <span class="detail-label">Course</span>
            <span class="detail-value">${student.course}</span>
        </div>

    </c:when>

    <c:otherwise>

        <div class="not-found">
            <i class="bi bi-exclamation-circle"></i>

            <h4 class="mt-3">Student Not Found!</h4>

            <p class="text-secondary">
                No student record exists with the given ID.
            </p>
        </div>

    </c:otherwise>

</c:choose>


            <!-- Navigation Buttons -->
            <div class="d-flex justify-content-center flex-wrap gap-3 mt-4">

                <a href="${pageContext.request.contextPath}/search"
                   class="btn-search">
                    <i class="bi bi-search"></i>
                    Search Again
                </a>

                <a href="${pageContext.request.contextPath}/"
                   class="btn-home">
                    <i class="bi bi-house-fill"></i>
                    Go to Home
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
