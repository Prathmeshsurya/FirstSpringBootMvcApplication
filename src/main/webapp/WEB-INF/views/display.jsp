
<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"
    isELIgnored="false"%>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>All Student Details</title>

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
            margin-top: 45px;
            margin-bottom: 50px;
        }

        .page-title {
            color: #172554;
            font-weight: 700;
        }

        .table-card {
            background: white;
            padding: 25px;
            border-radius: 15px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.06);
        }

        .table thead th {
            background: #1e40af;
            color: white;
            padding: 15px;
            white-space: nowrap;
        }

        .table tbody td {
            padding: 14px;
            vertical-align: middle;
            color: #334155;
        }

        .table tbody tr:hover {
            background: #eff6ff;
        }

        .btn-update {
            background: #2563eb;
            color: white;
            padding: 6px 13px;
            border-radius: 6px;
            text-decoration: none;
            font-size: 13px;
        }

        .btn-update:hover {
            background: #1e40af;
            color: white;
        }

        .btn-delete {
            background: #dc2626;
            color: white;
            padding: 6px 13px;
            border-radius: 6px;
            text-decoration: none;
            font-size: 13px;
        }

        .btn-delete:hover {
            background: #b91c1c;
            color: white;
        }

        .btn-home {
            background: #64748b;
            color: white;
            padding: 10px 20px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 600;
        }

        .btn-home:hover {
            background: #475569;
            color: white;
        }

        .empty-message {
            padding: 30px;
            text-align: center;
            color: #64748b;
        }

        footer {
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

    <!-- Main Content -->
    <div class="container main-container">

        <div class="d-flex justify-content-between align-items-center flex-wrap gap-3 mb-4">

            <div>
                <h2 class="page-title">
                    <i class="bi bi-people-fill"></i>
                    All Student Details
                </h2>

                <p class="text-secondary mb-0">
                    Manage, update and delete student records.
                </p>
            </div>

            <a href="${pageContext.request.contextPath}/insert"
               class="btn btn-primary">
                <i class="bi bi-person-plus-fill"></i>
                Add Student
            </a>

        </div>

        <!-- Student Table -->
        <div class="table-card">

            <div class="table-responsive">

                <table class="table table-bordered table-hover text-center mb-0">

                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Name</th>
                            <th>Email</th>
                            <th>Course</th>
                            <th>Operations</th>
                        </tr>
                    </thead>

                    <tbody>

                        <c:forEach var="s" items="${students}">

                            <tr>

                                <td>${s.id}</td>

                                <td class="fw-semibold">
                                    ${s.name}
                                </td>

                                <td>${s.email}</td>

                                <td>
                                    <span class="badge bg-info text-dark">
                                        ${s.course}
                                    </span>
                                </td>

                                <td>

                                    <a href="${pageContext.request.contextPath}/edit?id=${s.id}"
                                       class="btn-update">
                                        <i class="bi bi-pencil-square"></i>
                                        Update
                                    </a>

                                    <a href="${pageContext.request.contextPath}/delete?id=${s.id}"
                                       class="btn-delete"
                                       onclick="return confirm('Delete this student?')">
                                        <i class="bi bi-trash-fill"></i>
                                        Delete
                                    </a>

                                </td>

                            </tr>

                        </c:forEach>

                        <c:if test="${empty students}">
                            <tr>
                                <td colspan="5" class="empty-message">
                                    <i class="bi bi-inbox fs-1"></i>
                                    <h5 class="mt-2">No Students Found</h5>
                                    <p class="mb-0">
                                        No student records are currently available.
                                    </p>
                                </td>
                            </tr>
                        </c:if>

                    </tbody>

                </table>

            </div>

        </div>

        <!-- Home Button -->
        <div class="mt-4">
            <a href="${pageContext.request.contextPath}/"
               class="btn-home">
                <i class="bi bi-arrow-left"></i>
                Back to Home
            </a>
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
