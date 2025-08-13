<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
    <title>Upload Video</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    
    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background: url('https://images.unsplash.com/photo-1596495577886-d920f1fb7238') no-repeat center center fixed;
            background-size: cover;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .upload-card {
            background-color: rgba(255, 255, 255, 0.96);
            padding: 2rem;
            border-radius: 20px;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.25);
            width: 100%;
            max-width: 600px;
        }

        h3 {
            text-align: center;
            margin-bottom: 1.5rem;
            color: #0d6efd;
        }

        .form-label {
            font-weight: 600;
        }
    </style>
</head>
<body>
    <div class="upload-card">
        <h3>📤 Upload New Video</h3>
        <form method="post" enctype="multipart/form-data" action="upload">
            <div class="mb-3">
                <label class="form-label">Title</label>
                <input type="text" name="title" class="form-control" placeholder="Enter video title" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Description</label>
                <textarea name="description" class="form-control" rows="3" placeholder="Enter description" required></textarea>
            </div>

            <div class="mb-3">
                <label class="form-label">Class Level</label>
                <select name="classLevel" class="form-select" required>
                    <option value="">-- Select Class --</option>
                    <option>Class 6</option>
                    <option>Class 7</option>
                    <option>Class 8</option>
                    <option>Class 9</option>
                    <option>Class 10</option>
                    <option>Class 11</option>
                    <option>Class 12</option>
                </select>
            </div>

            <div class="mb-3">
                <label class="form-label">Video Type</label>
                <select name="videoType" class="form-select" required>
                    <option value="">-- Select Type --</option>
                    <option>FREE</option>
                    <option>PAID</option>
                </select>
            </div>

            <div class="mb-3">
                <label class="form-label">Select Video File</label>
                <input type="file" name="videoFile" class="form-control" required>
            </div>

            <button type="submit" class="btn btn-success w-100">🚀 Upload Video</button>
        </form>

        <!-- Back Button -->
        <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn btn-secondary mt-3 w-100">🔙 Back to Dashboard</a>
    </div>
</body>
</html>


