<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
    <title>Contact Us - Math Video Platform</title>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet"/>

    <style>
        body {
            background: url('${pageContext.request.contextPath}/resources/images/Developer.jpeg') no-repeat center top fixed;
            background-size: cover;
            background-position-y: 5%;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        .main-section {
            flex: 1;
            display: flex;
            justify-content: center;
            align-items: flex-start;
            padding-top: 160px; /* more space above the contact card */
            padding-bottom: 100px; /* to push footer down */
        }

        .overlay {
            background-color: rgba(255, 255, 255, 0.93);
            padding: 40px 25px;
            border-radius: 15px;
            max-width: 700px;
            width: 100%;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.3);
        }

        .contact-title {
            font-weight: 700;
            font-size: 28px;
            color: #198754;
        }

        .contact-detail i {
            color: #0d6efd;
            margin-right: 10px;
        }

        footer {
            background-color: #1c1c1c;
            color: #ccc;
            padding: 20px 0 5px 0;
        }

        .quick-links a {
            color: #ccc;
            text-decoration: none;
            margin: 0 10px;
        }

        .quick-links a:hover {
            color: #fff;
        }

        marquee {
            color: #0dcaf0;
            font-weight: 500;
        }
    </style>
</head>
<body>

<!-- MAIN CONTENT -->
<div class="main-section">
    <div class="overlay">
        <h2 class="contact-title text-center mb-4">📞 Contact Us</h2>
        <p class="contact-detail"><i class="bi bi-envelope-fill"></i> <strong>Email:</strong> support@mathplatform.com</p>
        <p class="contact-detail"><i class="bi bi-telephone-fill"></i> <strong>Phone:</strong> +91-8741898523</p>
        <p class="contact-detail"><i class="bi bi-geo-alt-fill"></i> <strong>Address:</strong> Jaipur, Rajasthan, India</p>
        <div class="text-center mt-4">
            <a href="${pageContext.request.contextPath}/index.jsp" class="btn btn-outline-secondary">⬅ Back to Home</a>
        </div>
    </div>
</div>

<!-- FOOTER -->
<footer>
    <div class="container text-center">
        <div class="quick-links mb-3">
            <a href="https://www.google.com" target="_blank">🌐 Google</a> |
            <a href="https://www.police.rajasthan.gov.in" target="_blank">🚓 RajPolice</a> |
            <a href="https://www.youtube.com" target="_blank">📺 YouTube</a> |
            <a href="https://www.gmail.com" target="_blank">✉️ Gmail</a>
        </div>
        <marquee behavior="scroll" direction="left">THIS WEBSITE IS DESIGN & DEVELOPED BY SHANKAR LAL JAT (TCG SCRB JAIPUR)</marquee>
        <p class="mt-2 small">© 2025 Math Video Platform. All rights reserved.</p>
    </div>
</footer>

<!-- Bootstrap Bundle JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>



