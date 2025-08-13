<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
    <title>Forgot Password - Math Platform</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
    
    <style>
        body {
            background: url('https://images.unsplash.com/photo-1586281380349-632531db7ed5') no-repeat center center fixed;
            background-size: cover;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .forgot-card {
            background-color: rgba(255, 255, 255, 0.95);
            padding: 2rem 2.5rem;
            border-radius: 15px;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.3);
            max-width: 450px;
            width: 100%;
        }
        .forgot-card h3 {
            font-weight: 700;
            margin-bottom: 1.5rem;
            color: #dc3545;
        }
        .form-label {
            font-weight: 600;
        }
        .footer-note {
            font-size: 0.9rem;
            color: #666;
            margin-top: 1rem;
            text-align: center;
        }
    </style>
</head>
<body>

<div class="forgot-card">
    <div class="text-start mb-3">
        <a href="${pageContext.request.contextPath}/user/login" class="btn btn-outline-secondary btn-sm">🔙 Back to Login</a>
    </div>

    <h3 class="text-center">🔐 Forgot Password</h3>
    <p class="text-center text-muted">Enter your registered email to receive an OTP.</p>

    <form method="post" action="forgot">
        <div class="mb-3">
            <label class="form-label">Email Address</label>
            <input type="email" name="email" class="form-control" placeholder="you@example.com" required />
        </div>
        <button class="btn btn-danger w-100">📩 Send OTP</button>
    </form>

    <c:if test="${not empty error}">
        <div class="alert alert-danger mt-3 text-center">${error}</div>
    </c:if>

    <div class="footer-note">Make sure your email is registered on the platform.</div>
</div>

</body>
</html>

