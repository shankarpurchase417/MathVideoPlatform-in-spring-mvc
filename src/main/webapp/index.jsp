<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Select Role - Math Video Platform</title>
<meta name="viewport" content="width=device-width, initial-scale=1">

<!-- Bootstrap 5 CSS -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
	rel="stylesheet" />

<style>
body {
	background-image:
		url('https://cdn.pixabay.com/photo/2017/08/30/07/52/school-2691734_1280.jpg');
	background-size: cover;
	background-position: center;
	background-repeat: no-repeat;
	min-height: 100vh;
	display: flex;
	flex-direction: column;
}

.overlay {
	flex: 1;
	background-color: rgba(0, 0, 0, 0.6);
	display: flex;
	justify-content: center;
	align-items: center;
	padding: 30px;
}

.role-card {
	background: rgba(255, 255, 255, 0.96);
	border-radius: 16px;
	padding: 40px;
	width: 100%;
	max-width: 500px;
	box-shadow: 0 10px 25px rgba(0, 0, 0, 0.4);
	text-align: center;
}

.btn-role {
	font-size: 18px;
	padding: 14px 28px;
	margin: 10px;
	width: 45%;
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

.navbar-brand img {
	height: 30px;
	margin-right: 10px;
}

.nav-link:hover {
	color: #ffc107 !important;
}

@media ( max-width : 576px) {
	.btn-role {
		width: 100%;
	}
}
</style>
</head>
<body>

	<!-- NAVBAR -->
	<nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow">
		<div class="container">
			<a class="navbar-brand" href="${pageContext.request.contextPath}/">
				<img
				src="data:image/jpeg;base64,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"
				alt="Logo"> MathPlatform
			</a>
			<button class="navbar-toggler" type="button"
				data-bs-toggle="collapse" data-bs-target="#mainNav">
				<span class="navbar-toggler-icon"></span>
			</button>
			<div class="collapse navbar-collapse" id="mainNav">
				<ul class="navbar-nav ms-auto">
					<li class="nav-item"><a class="nav-link"
						href="${pageContext.request.contextPath}/">🏠 Home</a></li>
					<li class="nav-item"><a class="nav-link"
						href="${pageContext.request.contextPath}/about">ℹ️ About Us</a></li>
					<li class="nav-item"><a class="nav-link"
						href="${pageContext.request.contextPath}/contact">📞 Contact</a></li>
					<li class="nav-item"><a class="nav-link"
						href="${pageContext.request.contextPath}/news">📰 News</a></li>
				</ul>
			</div>
		</div>
	</nav>

	<!-- ROLE SELECTION -->
	<div class="overlay">
		<div class="role-card">
			<h3 class="text-primary mb-4">🎓 Select Your Role</h3>
			<a href="${pageContext.request.contextPath}/user/login"
				class="btn btn-primary btn-role">👨‍🎓 User</a> <a
				href="${pageContext.request.contextPath}/admin/login"
				class="btn btn-danger btn-role">👨‍🏫 Admin</a>
		</div>
	</div>

	<!-- FOOTER -->
	<footer>
		<div class="container text-center">
			<div class="quick-links mb-3">
				<a href="https://www.google.com" target="_blank">🌐 Google</a> | <a
					href="https://www.police.rajasthan.gov.in" target="_blank">🚓
					RajPolice</a> | <a href="https://www.youtube.com" target="_blank">📺
					YouTube</a> | <a href="https://www.gmail.com" target="_blank">✉️
					Gmail</a>
			</div>
			<marquee behavior="scroll" direction="left">THIS WEBSITE IS
				DESIGNED & DEVELOPED BY SHANKAR LAL JAT (TCG SCRB JAIPUR)</marquee>
			<p class="mt-2 small">© 2025 Math Video Platform. All rights
				reserved.</p>
		</div>
	</footer>

	<!-- Bootstrap JS -->
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>

