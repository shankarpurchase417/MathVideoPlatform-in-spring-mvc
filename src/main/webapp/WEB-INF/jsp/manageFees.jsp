<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Manage Class Fees</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <style>
        body {
            background: #f8f9fa;
        }
        .card {
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.05);
        }
        .table th {
            background-color: #0d6efd;
            color: white;
        }
        .btn-success {
            width: 100%;
        }
        .page-title {
            font-weight: 700;
            color: #0d6efd;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
<div class="container mt-5">
    <div class="card p-4">
        <h3 class="text-center page-title">📊 Manage Class-wise Fees</h3>
        <div class="table-responsive">
            <table class="table table-bordered align-middle text-center">
                <thead>
                    <tr>
                        <th>Class</th>
                        <th>Current Fee (₹)</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="fee" items="${fees}">
                        <tr>
                            <form method="post" action="update">
                                <td class="fw-semibold">${fee.classLevel}</td>
                                <td>
                                    <input type="number" name="amount" class="form-control" value="${fee.amount}" required/>
                                </td>
                                <td>
                                    <input type="hidden" name="classLevel" value="${fee.classLevel}"/>
                                    <button class="btn btn-success btn-sm">💾 Update</button>
                                </td>
                            </form>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
        <div class="text-end mt-3">
            <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn btn-outline-primary">🔙 Back to Dashboard</a>
        </div>
    </div>
</div>

<!-- Bootstrap JS (Optional) -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

