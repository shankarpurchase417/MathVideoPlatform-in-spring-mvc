<%@ page contentType="text/html; charset=UTF-8" isELIgnored="false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>📰 Latest News & Updates | Math Video Platform</title>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet"/>

    <style>
        body {
            background: linear-gradient(to right, #f2f6fc, #d6e4f0);
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        .header-bar {
            background: #001f3f;
            color: white;
            padding: 20px 0;
            text-align: center;
        }

        .header-bar h1 {
            font-weight: 700;
            font-size: 26px;
        }

        .news-container {
            flex: 1;
            padding: 40px 20px;
            display: flex;
            justify-content: center;
        }

        .news-box {
            background: #fff;
            padding: 30px 25px;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            width: 100%;
            max-width: 900px;
        }

        .nav-tabs .nav-link.active {
            background-color: #0d6efd;
            color: white;
            font-weight: bold;
        }

        .news-ticker {
            height: 180px;
            overflow: hidden;
            position: relative;
        }

        .news-ticker ul {
            list-style: none;
            padding: 0;
            margin: 0;
            animation: scrollNews 12s linear infinite;
        }

        .news-ticker li {
            padding: 10px 0;
            font-size: 16px;
            border-bottom: 1px dashed #ccc;
        }

        .static-news li {
            padding: 12px 0;
            font-size: 16px;
            border-bottom: 1px solid #ddd;
        }

        @keyframes scrollNews {
            0%   { transform: translateY(0); }
            100% { transform: translateY(-100%); }
        }

        .btn-back-home {
            margin-top: 30px;
        }

        footer {
            background-color: #001f3f;
            color: #ccc;
            padding: 20px 0 10px;
            text-align: center;
        }

        .quick-links a {
            color: #adb5bd;
            margin: 0 10px;
            text-decoration: none;
        }

        .quick-links a:hover {
            color: #fff;
        }

        marquee {
            color: #0dcaf0;
            font-weight: 500;
            margin-top: 10px;
        }

        @media (max-width: 576px) {
            .news-box {
                padding: 20px 15px;
            }

            .news-ticker li, .static-news li {
                font-size: 14px;
            }

            .header-bar h1 {
                font-size: 20px;
            }
        }
    </style>
</head>
<body>

<!-- HEADER -->
<div class="header-bar">
    <h1>📰 Latest News & Updates</h1>
</div>

<!-- MAIN CONTENT -->
<div class="news-container">
    <div class="news-box">
        <!-- Nav Tabs -->
        <ul class="nav nav-tabs justify-content-center mb-4" role="tablist">
            <li class="nav-item">
                <a class="nav-link active" data-bs-toggle="tab" href="#scrollingNews" role="tab">🔁 Scrolling News</a>
            </li>
            <li class="nav-item">
                <a class="nav-link" data-bs-toggle="tab" href="#staticNews" role="tab">📋 Full News List</a>
            </li>
        </ul>

        <!-- Tab Content -->
        <div class="tab-content">
            <!-- Scrolling News -->
            <div class="tab-pane fade show active" id="scrollingNews" role="tabpanel">
                <div class="news-ticker">
                    <ul>
                        <c:forEach var="news" items="${newsList}">
                            <li>
                                <i class="bi bi-calendar-check text-primary"></i>
                                <fmt:formatDate value="${news.createdAt}" pattern="dd MMM yyyy" />
                                - ${news.title}
                            </li>
                        </c:forEach>
                        <c:if test="${empty newsList}">
                            <li class="text-muted">No news available at the moment.</li>
                        </c:if>
                    </ul>
                </div>
            </div>

            <!-- Static News -->
            <div class="tab-pane fade" id="staticNews" role="tabpanel">
                <ul class="static-news mt-3">
                    <c:forEach var="news" items="${newsList}">
                        <li>
                            <i class="bi bi-calendar-check text-success"></i>
                            <fmt:formatDate value="${news.createdAt}" pattern="dd MMM yyyy" />
                            - ${news.title}
                        </li>
                    </c:forEach>
                    <c:if test="${empty newsList}">
                        <li class="text-muted">No news available at the moment.</li>
                    </c:if>
                </ul>
            </div>
        </div>

        <!-- Back Button -->
        <div class="text-center btn-back-home">
            <a href="${pageContext.request.contextPath}/index.jsp" class="btn btn-outline-primary">⬅ Back to Home</a>
        </div>
    </div>
</div>

<!-- FOOTER -->
<footer>
    <div class="container">
        <div class="quick-links mb-2">
            <a href="https://www.google.com" target="_blank">🌐 Google</a> |
            <a href="https://www.police.rajasthan.gov.in" target="_blank">🚓 RajPolice</a> |
            <a href="https://www.youtube.com" target="_blank">📺 YouTube</a> |
            <a href="https://www.gmail.com" target="_blank">✉️ Gmail</a>
        </div>
        <marquee behavior="scroll" direction="left">THIS WEBSITE IS DESIGNED & DEVELOPED BY SHANKAR LAL JAT (TCG SCRB JAIPUR)</marquee>
        <p class="small mt-2">© 2025 Math Video Platform. All rights reserved.</p>
    </div>
</footer>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>





