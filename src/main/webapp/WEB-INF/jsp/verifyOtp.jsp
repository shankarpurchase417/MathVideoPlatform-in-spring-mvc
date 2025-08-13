<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>OTP Verification</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    
    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>

    <style>
        body {
            background: linear-gradient(to right, #e3f2fd, #fff);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }
        .otp-card {
            background-color: #ffffff;
            padding: 2rem;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            width: 100%;
            max-width: 450px;
        }
        .otp-card h3 {
            font-weight: 700;
            color: #0d6efd;
        }
        .form-label {
            font-weight: 600;
        }
        .resend-btn {
            font-size: 0.9rem;
        }
        .timer-text {
            font-size: 1rem;
            color: #dc3545;
            font-weight: bold;
        }
    </style>
</head>
<body>

<div class="otp-card">
    <h3 class="text-center mb-3">🔐 OTP Verification</h3>
    
    <p class="text-center">OTP sent to <strong>${email}</strong></p>
    <p class="text-center timer-text">⏳ OTP expires in <span id="timer">02:00</span></p>

    <form method="post" action="${sessionScope.resetOtp != null ? 'verifyResetOtp' : 'verifyOtp'}">
        <div class="mb-3">
            <label class="form-label">Enter OTP</label>
            <input type="text" name="otp" class="form-control" placeholder="Enter your 6-digit OTP" required />
        </div>
        <button type="submit" class="btn btn-success w-100">✅ Verify</button>
    </form>

    <div class="text-center mt-3">
        <form method="get" action="resendOtp">
            <button class="btn btn-link resend-btn" type="submit">🔁 Resend OTP</button>
        </form>
    </div>

    <c:if test="${not empty error}">
        <p class="text-danger text-center mt-2">${error}</p>
    </c:if>
</div>

<!-- ✅ Timer Script -->
<script>
    document.addEventListener("DOMContentLoaded", function () {
        console.log("Timer started...");
        let duration = 2 * 60; // 2 minutes
        const display = document.getElementById('timer');

        if (!display) {
            console.error("Timer element not found");
            return;
        }

        const countdown = setInterval(() => {
            const minutes = Math.floor(duration / 60);
            const seconds = duration % 60;
            display.textContent =
                `${minutes.toString().padStart(2, '0')}:${seconds.toString().padStart(2, '0')}`;

            if (--duration < 0) {
                clearInterval(countdown);
                display.textContent = "⛔ Expired";
                console.log("Timer expired.");
            }
        }, 1000);
    });
</script>

</body>
</html>



