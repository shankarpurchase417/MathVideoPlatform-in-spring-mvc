<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
    <title>Video Statistics</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <style>
        body {
            background: linear-gradient(to right, #e0f7fa, #f1f8e9);
            font-family: 'Segoe UI', sans-serif;
        }
        .stat-card {
            border-radius: 15px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            padding: 20px;
            color: white;
        }
        .bg-free {
            background-color: #4caf50;
        }
        .bg-paid {
            background-color: #fbc02d;
        }
        .bg-total {
            background-color: #2196f3;
        }
        .table-container {
            background: white;
            padding: 20px;
            border-radius: 12px;
            box-shadow: 0 3px 10px rgba(0,0,0,0.1);
        }
        .badge-class {
            font-size: 0.95rem;
        }
    </style>
</head>
<body>
<div class="container mt-4">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h3 class="text-primary fw-bold">📈 Video Statistics</h3>
        <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn btn-outline-secondary btn-sm">🔙 Back to Dashboard</a>
    </div>

    <!-- Stats Row -->
    <div class="row text-white mb-4">
        <div class="col-md-4 mb-3">
            <div class="stat-card bg-total text-center">
                <h5>Total Videos</h5>
                <h2>${total}</h2>
            </div>
        </div>
        <div class="col-md-4 mb-3">
            <div class="stat-card bg-free text-center">
                <h5>Free Videos</h5>
                <h2>${freeCount}</h2>
            </div>
        </div>
        <div class="col-md-4 mb-3">
            <div class="stat-card bg-paid text-center">
                <h5>Paid Videos</h5>
                <h2>${paidCount}</h2>
            </div>
        </div>
    </div>

    <!-- Class Wise Count -->
    <div class="table-container mb-4">
        <h5 class="mb-3 fw-semibold">📚 Class-wise Video Count</h5>
        <ul class="list-group">
            <c:forEach var="entry" items="${classWiseCount}">
                <li class="list-group-item d-flex justify-content-between align-items-center">
                    <span class="fw-semibold">${entry.key}</span>
                    <span class="badge bg-primary rounded-pill badge-class">${entry.value}</span>
                </li>
            </c:forEach>
        </ul>
    </div>

    <!-- Recent Uploads Table -->
    <div class="table-container mb-5">
        <h5 class="mb-3 fw-semibold">🕒 Recent Uploads</h5>
        <div class="table-responsive">
            <table class="table table-bordered table-hover align-middle">
                <thead class="table-light">
                    <tr>
                        <th>Title</th>
                        <th>Class</th>
                        <th>Type</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="v" items="${recentVideos}">
                        <tr>
                            <td>${v.title}</td>
                            <td>${v.classLevel}</td>
                            <td>
                                <span class="badge ${v.videoType == 'FREE' ? 'bg-success' : 'bg-warning'}">${v.videoType}</span>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>
</body>
</html>

