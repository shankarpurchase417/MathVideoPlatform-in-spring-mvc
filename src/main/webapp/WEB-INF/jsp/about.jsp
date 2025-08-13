<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
    <title>About Us - Math Video Platform</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>

    <style>
        body {
            background-color: #f9f9f9;
            font-family: 'Segoe UI', sans-serif;
        }

        .header {
            background: linear-gradient(to right, #007bff, #00c6ff);
            color: white;
            padding: 40px 20px;
            text-align: center;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }

        .section {
            padding: 40px 20px;
        }

        .section h4 {
            color: #0d6efd;
            margin-bottom: 20px;
        }

        .card {
            border: none;
            box-shadow: 0 4px 10px rgba(0,0,0,0.05);
        }

        footer {
            background-color: #1c1c1c;
            color: #ccc;
            padding: 15px 0;
            text-align: center;
        }

        .btn-back {
            margin-top: 30px;
        }
    </style>
</head>
<body>

    <!-- HEADER -->
    <div class="header">
        <h1>About Math Video Platform</h1>
        <p>Empowering Students with Visual Mathematics Learning</p>
    </div>

    <!-- WHO WE ARE -->
    <div class="container section">
        <div class="row">
            <div class="col-md-8">
                <h4>📘 Who We Are</h4>
                <p>
                    Math Video Platform is an initiative to simplify mathematics through visual and engaging videos.
                    Whether you're a Class 6 student just beginning with fractions, or a Class 12 student mastering calculus,
                    we've got you covered with free and paid content, curated by expert teachers.
                </p>
                <p>
                    Our platform is designed to make math fun, easy, and accessible to every student, regardless of background.
                </p>
            </div>
            <div class="col-md-2">
                <img src="${pageContext.request.contextPath}/resources/images/Developer.jpeg" class="img-fluid rounded" alt="Math Education"/>
            </div>
        </div>
    </div>

    <!-- MISSION & VISION -->
    <div class="container section bg-white rounded">
        <div class="row text-center">
            <div class="col-md-6 mb-4">
                <div class="card p-4">
                    <h4>🎯 Our Mission</h4>
                    <p>To provide high-quality math video content that makes learning interactive, visual, and easy for every learner.</p>
                </div>
            </div>
            <div class="col-md-6 mb-4">
                <div class="card p-4">
                    <h4>🚀 Our Vision</h4>
                    <p>To become India’s leading platform for visual mathematics learning by bridging the gap between curiosity and understanding.</p>
                </div>
            </div>
        </div>
    </div>

    <!-- OUR TEAM -->
    <div class="container section">
        <h4 class="text-center">👨‍💻 Meet The Developer</h4>
        <div class="text-center">
            <img src="${pageContext.request.contextPath}/resources/images/Developer.jpeg" class="rounded-circle" width="100" alt="Developer">

            <p class="mt-3"><strong>Shankar Lal Jat</strong><br>Developer - TCG, SCRB Jaipur</p>
        </div>
    </div>

    <!-- BACK BUTTON -->
    <div class="text-center btn-back">
        <a href="${pageContext.request.contextPath}/index.jsp" class="btn btn-secondary">⬅ Back to Home</a>
    </div>

    <!-- FOOTER -->
    <footer>
        <p>© 2025 Math Video Platform. All rights reserved.</p>
    </footer>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
