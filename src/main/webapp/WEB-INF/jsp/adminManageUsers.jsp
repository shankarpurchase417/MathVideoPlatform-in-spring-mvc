<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Manage Users</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    
    <!-- ✅ Bootstrap CSS & Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet"/>

    <style>
        body {
            background: linear-gradient(to right, #f8f9fa, #e9ecef);
            min-height: 100vh;
        }

        .container {
            padding-top: 40px;
            padding-bottom: 40px;
        }

        .form-card {
            background: #ffffff;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 8px 16px rgba(0,0,0,0.05);
            margin-bottom: 30px;
        }

        .table th, .table td {
            vertical-align: middle;
        }

        .btn i {
            margin-right: 5px;
        }

        .btn-add {
            background-color: #28a745;
            color: white;
        }

        .btn-update {
            background-color: #ffc107;
            color: white;
        }

        .btn-edit, .btn-delete {
            font-size: 14px;
        }

        .table-container {
            background: #ffffff;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 8px 16px rgba(0,0,0,0.05);
        }

        h3 {
            font-weight: 700;
            color: #0d6efd;
        }
    </style>
</head>
<body>

<div class="container">
    <h3 class="text-center mb-4">👥 Manage Users</h3>

    <!-- ✅ Form Section -->
<div class="form-card">
    <form method="post" action="${pageContext.request.contextPath}/admin/users/${editMode ? 'update' : 'add'}">
        <input type="hidden" name="id" value="${user.id}"/>
        <div class="row g-3">
            <div class="col-md-3">
                <input type="text" name="name" class="form-control" placeholder="Full Name" value="${user.name}" required/>
            </div>
            <div class="col-md-3">
                <input type="email" name="email" class="form-control" placeholder="Email Address" value="${user.email}" required/>
            </div>
            <div class="col-md-2">
                <input type="password" name="password" class="form-control" placeholder="Password" value="${user.password}" required/>
            </div>
            <div class="col-md-2">
                <select name="role" class="form-select">
                    <option value="USER" ${user.role == 'USER' ? 'selected' : ''}>USER</option>
                    <option value="ADMIN" ${user.role == 'ADMIN' ? 'selected' : ''}>ADMIN</option>
                </select>
            </div>
            <div class="col-md-2">
                <button class="btn w-100 ${editMode ? 'btn-update' : 'btn-add'}" type="submit">
                    <i class="bi ${editMode ? 'bi-arrow-repeat' : 'bi-person-plus'}"></i>
                    ${editMode ? 'Update' : 'Add'} User
                </button>
            </div>
        </div>
    </form>
</div>


    <!-- ✅ User Table -->
    <div class="table-container">
        <table class="table table-bordered table-hover table-striped align-middle">
            <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Role</th>
                    <th style="width: 180px;">Actions</th>
                </tr>
            </thead>
            <tbody>
            <c:forEach var="u" items="${users}">
                <tr>
                    <td>${u.id}</td>
                    <td>${u.name}</td>
                    <td>${u.email}</td>
                    <td>${u.role}</td>
                    <td>
                        <a href="${pageContext.request.contextPath}/admin/users/edit/${u.id}" class="btn btn-sm btn-primary btn-edit">
                            <i class="bi bi-pencil-square"></i>Edit
                        </a>
                        <a href="${pageContext.request.contextPath}/admin/users/delete/${u.id}" class="btn btn-sm btn-danger btn-delete" onclick="return confirm('Are you sure you want to delete this user?')">
                            <i class="bi bi-trash"></i>Delete
                        </a>
                    </td>
                </tr>
            </c:forEach>
            </tbody>
        </table>
    </div>

    <div class="text-center mt-4">
        <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn btn-secondary">
            <i class="bi bi-arrow-left-circle"></i> Back to Dashboard
        </a>
    </div>
</div>

<!-- ✅ Bootstrap Bundle -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

