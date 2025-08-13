<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Free Videos</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <!-- ✅ Bootstrap CSS & Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet"/>

    <style>
        body {
            background: linear-gradient(to right, #f8f9fa, #e9ecef);
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        .navbar-brand {
            font-weight: bold;
            color: #0d6efd;
        }

        .container {
            flex: 1;
        }

        .video-card {
            border: none;
            border-radius: 12px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
            transition: 0.3s ease-in-out;
        }

        .video-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 20px rgba(0,0,0,0.1);
        }

        .video-title {
            font-weight: 600;
            font-size: 18px;
            color: #0d6efd;
        }

        .video-description {
            font-size: 15px;
            color: #6c757d;
        }

        .play-btn {
            width: 100%;
        }

        .modal-content {
            background-color: #000;
            border: none;
            border-radius: 10px;
        }

        video {
            width: 100%;
            height: auto;
            border-radius: 10px;
        }

        .footer {
            background: #1c1c1c;
            color: #ccc;
            text-align: center;
            padding: 20px 0 10px;
        }

        .footer a {
            color: #ccc;
            text-decoration: none;
            margin: 0 10px;
        }

        .footer a:hover {
            color: #fff;
        }

        marquee {
            font-weight: 500;
            color: #0dcaf0;
        }
    </style>
</head>
<body>

<!-- ✅ Navbar -->
<nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm">
    <div class="container-fluid">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/userdashboard">📚 MathVideoPlatform</a>
        <div class="d-flex">
            <a href="${pageContext.request.contextPath}/user/logout" class="btn btn-outline-danger">Logout</a>
        </div>
    </div>
</nav>

<!-- ✅ Page Content -->
<div class="container py-5">
    <h3 class="text-center mb-4 text-primary">🎓 Free Videos for ${classLevel}</h3>

    <div class="row">
        <c:forEach var="video" items="${videos}">
            <div class="col-md-6 col-lg-4 mb-4">
                <div class="card video-card h-100">
                    <div class="card-body">
                        <h5 class="video-title mb-2">${video.title}</h5>
                        <p class="video-description">${video.description}</p>
                        <button class="btn btn-sm btn-primary play-btn" 
                                data-bs-toggle="modal" 
                                data-bs-target="#videoModal" 
                                data-video-url="${pageContext.request.contextPath}/${video.filePath}">
                            ▶️ Play Video
                        </button>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>

    <div class="text-center mt-4">
        <a href="${pageContext.request.contextPath}/user/dashboard" class="btn btn-secondary">← Back to Dashboard</a>
    </div>
</div>

<!-- ✅ Modal for Video -->
<div class="modal fade" id="videoModal" tabindex="-1" aria-labelledby="videoModalLabel" aria-hidden="true">
  <div class="modal-dialog modal-xl modal-dialog-centered">
    <div class="modal-content">
      <div class="modal-body p-0">
        <video id="videoPlayer" controls autoplay>
            <source src="" type="video/mp4">
            Your browser does not support HTML5 video.
        </video>
      </div>
    </div>
  </div>
</div>

<!-- ✅ Footer -->
<footer class="footer mt-auto">
    <div class="container">
        <div class="mb-2">
            <a href="https://www.google.com" target="_blank">🌐 Google</a> |
            <a href="https://www.youtube.com" target="_blank">📺 YouTube</a> |
            <a href="https://www.gmail.com" target="_blank">✉️ Gmail</a> |
            <a href="https://www.police.rajasthan.gov.in" target="_blank">🚓 RajPolice</a>
        </div>
        <marquee behavior="scroll" direction="left">THIS WEBSITE IS DESIGNED & DEVELOPED BY SHANKAR LAL JAT (TCG SCRB JAIPUR)</marquee>
        <p class="small mt-2 mb-0">© 2025 Math Video Platform. All rights reserved.</p>
    </div>
</footer>

<!-- ✅ Bootstrap Bundle -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
    const videoModal = document.getElementById('videoModal');
    const videoPlayer = document.getElementById('videoPlayer');

    videoModal.addEventListener('show.bs.modal', function (event) {
        const button = event.relatedTarget;
        const videoUrl = button.getAttribute('data-video-url');
        videoPlayer.querySelector('source').src = videoUrl;
        videoPlayer.load();
    });

    videoModal.addEventListener('hidden.bs.modal', function () {
        videoPlayer.pause();
        videoPlayer.currentTime = 0;
    });
</script>

</body>
</html>




