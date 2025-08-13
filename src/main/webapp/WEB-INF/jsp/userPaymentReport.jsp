<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page isELIgnored = "false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Paid/Unpaid Users Report</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <style>
        .section-title {
            margin-top: 30px;
            margin-bottom: 15px;
        }
    </style>
</head>
<body class="bg-light">
<div class="container mt-4">
    <h2 class="text-center text-primary mb-4">📊 Paid & Unpaid Users Report</h2>

    <div class="section-title">
        <h4 class="text-success">✅ Paid Users</h4>
    </div>
    <div class="table-responsive">
        <table class="table table-bordered table-striped align-middle text-center">
            <thead class="table-success">
                <tr>
                    <th>Name</th><th>Email</th><th>Class</th><th>Amount</th><th>Payment Time</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="u" items="${paidUsers}">
                    <tr>
                        <td>${u.name}</td>
                        <td>${u.email}</td>
                        <td>${u.classLevel}</td>
                        <td>₹${u.amount}</td>
                        <td>${u.paymentTime}</td>
                    </tr>
                </c:forEach>
                <c:if test="${empty paidUsers}">
                    <tr><td colspan="5" class="text-muted">No paid users found.</td></tr>
                </c:if>
            </tbody>
        </table>
    </div>

    <div class="section-title">
        <h4 class="text-danger">🚫 Unpaid Users</h4>
    </div>
    <div class="table-responsive">
        <table class="table table-bordered table-striped align-middle text-center">
            <thead class="table-danger">
                <tr><th>Name</th><th>Email</th></tr>
            </thead>
            <tbody>
                <c:forEach var="u" items="${unpaidUsers}">
                    <tr>
                        <td>${u.name}</td>
                        <td>${u.email}</td>
                    </tr>
                </c:forEach>
                <c:if test="${empty unpaidUsers}">
                    <tr><td colspan="2" class="text-muted">No unpaid users found.</td></tr>
                </c:if>
            </tbody>
        </table>
    </div>

    <div class="text-end">
        <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn btn-outline-primary mt-3">🔙 Back to Dashboard</a>
    </div>
</div>
</body>
</html>
