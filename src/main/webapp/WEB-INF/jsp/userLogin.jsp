<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
    <title>User Login</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <style>
        body {
            background: url('https://images.unsplash.com/photo-1596495577886-d920f1fb7238') no-repeat center center fixed;
            background-size: cover;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .login-card {
            background-color: rgba(255, 255, 255, 0.95);
            padding: 2rem;
            border-radius: 15px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.3);
            width: 100%;
            max-width: 450px;
        }
        .login-card h3 {
            margin-bottom: 1.5rem;
            font-weight: 700;
            color: #0d6efd;
        }
        .form-label {
            font-weight: 600;
        }
    </style>
</head>
<body>
    <div class="login-card">
    <div class="mb-3 text-start">
    <a href="${pageContext.request.contextPath}/index.jsp" class="btn btn-outline-secondary btn-sm">🔙 Back to Role Selection</a>
</div>
    
        <h3 class="text-center">👨‍🎓 User Login</h3>
        <form method="post" action="login">
            <div class="mb-3">
                <label for="email" class="form-label">Email Address</label>
                <input type="email" name="email" id="email" class="form-control" placeholder="Enter your email" required />
            </div>
            <div class="mb-3">
                <label for="password" class="form-label">Password</label>
                <input type="password" name="password" id="password" class="form-control" placeholder="Enter your password" required />
            </div>
            <button type="submit" class="btn btn-primary w-100">Login</button>
            <div class="text-center mt-3">
                <small>Don't have an account? <a href="register">Register Now</a></small>
                <div class="text-center mt-2">
    <small><a href="${pageContext.request.contextPath}/user/forgot">Forgot Password?</a></small>
</div>
                
            </div>
        </form>
    </div>
</body>
</html>

