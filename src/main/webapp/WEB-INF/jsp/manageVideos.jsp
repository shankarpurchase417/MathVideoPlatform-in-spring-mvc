<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>

<!DOCTYPE html>
<html>
<head>
    <title>Manage Videos</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <style>
        body {
            background: #f2f6fc;
        }
        .table th, .table td {
            vertical-align: middle;
        }
        .table thead {
            background: #0d6efd;
            color: white;
        }
        .action-btns a {
            margin-right: 5px;
        }
        .card {
            border: none;
            box-shadow: 0 4px 8px rgba(0,0,0,0.08);
            border-radius: 12px;
        }
        .card-header {
            background-color: #0d6efd;
            color: white;
            border-top-left-radius: 12px;
            border-top-right-radius: 12px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .btn-back {
            font-size: 14px;
        }
    </style>
</head>
<body>
<div class="container mt-5">
    <div class="card">
        <div class="card-header">
            <h4 class="mb-0">📂 Manage Uploaded Videos</h4>
            <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn btn-light btn-sm btn-back">🔙 Back to Dashboard</a>
        </div>
        <div class="card-body">
            <div class="table-responsive">
                <table class="table table-hover table-bordered align-middle">
                    <thead class="text-center">
                        <tr>
                            <th>🎬 Title</th>
                            <th>🏫 Class</th>
                            <th>💡 Type</th>
                            <th>📝 Description</th>
                            <th>⚙️ Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="v" items="${videos}">
                            <tr>
                                <td>${v.title}</td>
                                <td>${v.classLevel}</td>
                                <td>
                                    <span class="badge ${v.videoType == 'FREE' ? 'bg-success' : 'bg-warning'}">${v.videoType}</span>
                                </td>
                                <td>${v.description}</td>
                                <td class="text-center action-btns">
                                    <a href="${pageContext.request.contextPath}/admin/video/delete/${v.id}" 
                                       class="btn btn-outline-danger btn-sm"
                                       onclick="return confirm('Are you sure you want to delete this video?')">
                                        🗑️ Delete
                                    </a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>
</body>
</html>


