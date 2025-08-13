<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page isELIgnored="false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Select Class</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: url('https://images.unsplash.com/photo-1584697964154-6f43a0a7a1b4') no-repeat center center fixed;
            background-size: cover;
            min-height: 100vh;
        }
        .video-selection-card {
            background-color: rgba(255, 255, 255, 0.95);
            padding: 2rem;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
            width: 100%;
            max-width: 500px;
            margin: auto;
        }
        h4 {
            text-align: center;
            margin-bottom: 1.5rem;
            font-weight: bold;
            color: #0d6efd;
        }
    </style>
</head>
<body>

<!-- ✅ Navbar with Logout -->
<nav class="navbar navbar-expand-lg navbar-light bg-light mb-4">
  <div class="container-fluid">
    <a class="navbar-brand" href="${pageContext.request.contextPath}/userdashboard">MathVideoPlatform</a>
    <div class="d-flex">
      <a href="${pageContext.request.contextPath}/user/logout" class="btn btn-outline-danger">Logout</a>
    </div>
  </div>
</nav>

<!-- ✅ Main Card -->
<div class="video-selection-card">
    <h4>🎓 Select Class to Watch Videos</h4>

    <form method="get" action="videos/free">
        <div class="mb-3">
            <label for="freeClass" class="form-label">Select Class for Free Videos</label>
            <select name="class" id="freeClass" class="form-select" required>
                <option value="">-- Select Class --</option>
                <option>Class 6</option>
                <option>Class 7</option>
                <option>Class 8</option>
                <option>Class 9</option>
                <option>Class 10</option>
            </select>
        </div>
        <button class="btn btn-success w-100" type="submit">🎥 View Free Videos</button>
    </form>

    <hr class="my-4">

    <form method="get" action="videos/paid">
        <div class="mb-3">
            <label for="paidClass" class="form-label">Select Class for Paid Videos</label>
            <select name="class" id="paidClass" class="form-select" required>
                <option value="">-- Select Class --</option>
                <option>Class 6</option>
                <option>Class 7</option>
                <option>Class 8</option>
                <option>Class 9</option>
                <option>Class 10</option>
            </select>
        </div>
        <button class="btn btn-primary w-100" type="submit">🔐 View Paid Videos</button>
    </form>
</div>

</body>
</html>

