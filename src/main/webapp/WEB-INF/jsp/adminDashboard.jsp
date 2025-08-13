<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page isELIgnored="false" %>
<%@ page session="true" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <style>
        body {
            background: linear-gradient(to right, #f0f4f8, #d9e4f5);
            min-height: 100vh;
        }

        .dashboard-container {
            margin-top: 60px;
            padding: 30px;
            background: #ffffff;
            border-radius: 15px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
        }

        .dashboard-heading {
            font-weight: bold;
            color: #198754;
        }

        .btn-lg {
            padding: 20px;
            font-size: 18px;
            border-radius: 12px;
        }
    </style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container-fluid">
        <a class="navbar-brand fw-bold" href="#">Admin Panel</a>
        <div class="d-flex">
            <span class="text-white me-3">👋 Hello, ${sessionScope.adminName}</span>
            <a href="${pageContext.request.contextPath}/admin/logout" class="btn btn-outline-light">Logout</a>
        </div>
    </div>
</nav>

<!-- Dashboard Content -->
<div class="container dashboard-container">
    <h3 class="text-center dashboard-heading mb-4">Welcome, Admin</h3>
    <div class="row g-3">
        <div class="col-md-4">
            <a href="video/upload" class="btn btn-primary btn-lg w-100">📤 Upload Video</a>
        </div>

        <div class="col-md-4">
            <a href="fees/manage" class="btn btn-warning btn-lg w-100">💳 Manage Fees</a>
        </div>

        <div class="col-md-4">
            <a href="${pageContext.request.contextPath}/admin/users/report" class="btn btn-success btn-lg w-100">📊 Paid/Unpaid Users</a>
        </div>

        <div class="col-md-4">
            <a href="${pageContext.request.contextPath}/admin/video/manage" class="btn btn-info btn-lg w-100">🎥 Manage Videos</a>
        </div>

        <div class="col-md-4">
            <a href="${pageContext.request.contextPath}/admin/video/stats" class="btn btn-dark btn-lg w-100">📈 Video Stats</a>
        </div>

        <!-- ✅ New Button: Manage News -->
        <div class="col-md-4">
            <a href="${pageContext.request.contextPath}/admin/news/manage" class="btn btn-secondary btn-lg w-100">📰 Manage News</a>
        </div>
        
        <div class="col-md-4">
    <a href="${pageContext.request.contextPath}/admin/users/manage" class="btn 	btn-danger btn-lg w-100">👥 Manage Users</a>
</div>
    </div>
    
</div>

</body>
</html>


