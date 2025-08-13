<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Manage News - Admin Panel</title>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <style>
        body {
            background-color: #f8f9fa;
        }
        .card {
            border: none;
            border-radius: 12px;
            box-shadow: 0 6px 20px rgba(0,0,0,0.08);
        }
        .card-header {
            background-color: #0d6efd;
            color: white;
            padding: 20px;
            border-top-left-radius: 12px;
            border-top-right-radius: 12px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .card-body {
            padding: 30px;
        }
        .table thead {
            background-color: #343a40;
            color: #fff;
        }
        .btn-back {
            font-size: 14px;
        }
        @media (max-width: 576px) {
            .card-body {
                padding: 20px 15px;
            }
            .btn {
                font-size: 14px;
            }
        }
    </style>
</head>
<body>

<div class="container mt-5">
    <div class="card">
        <div class="card-header">
            <h4 class="mb-0">📰 Manage Latest News</h4>
            <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn btn-light btn-sm btn-back">🔙 Back to Dashboard</a>
        </div>
        <div class="card-body">
            <!-- Add News Form -->
            <form action="${pageContext.request.contextPath}/admin/news/add" method="post" class="row g-3 mb-4">
                <div class="col-md-10 col-sm-8">
                    <input type="text" name="title" class="form-control" placeholder="Enter news title" required />
                </div>
                <div class="col-md-2 col-sm-4">
                    <button type="submit" class="btn btn-success w-100">➕ Add News</button>
                </div>
            </form>

            <!-- News Table -->
            <div class="table-responsive">
                <table class="table table-bordered align-middle table-hover bg-white">
                    <thead class="text-center">
                        <tr>
                            <th>#</th>
                            <th>📢 Title</th>
                            <th>📅 Created At</th>
                            <th>⚙️ Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${newsList}" var="news" varStatus="i">
                            <tr>
                                <td class="text-center">${i.index + 1}</td>
                                <td>${news.title}</td>
                                <td>
                                    <fmt:formatDate value="${news.createdAt}" pattern="dd MMM yyyy hh:mm a" />
                                </td>
                                <td class="text-center">
                                    <a href="${pageContext.request.contextPath}/admin/news/delete/${news.id}" 
                                       class="btn btn-sm btn-danger"
                                       onclick="return confirm('Are you sure you want to delete this news?');">
                                        🗑 Delete
                                    </a>
                                </td>
                            </tr>
                        </c:forEach>

                        <c:if test="${empty newsList}">
                            <tr>
                                <td colspan="4" class="text-center text-muted">No news available.</td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<!-- Bootstrap Bundle -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

