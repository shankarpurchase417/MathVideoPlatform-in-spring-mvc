<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
    <title>Reset Password - Math Platform</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet"/>

    <style>
        body {
            background: url('https://images.unsplash.com/photo-1601597111158-2fceff76f9a0') no-repeat center center fixed;
            background-size: cover;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .reset-card {
            background-color: rgba(255, 255, 255, 0.95);
            padding: 2rem 2.5rem;
            border-radius: 15px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.25);
            max-width: 480px;
            width: 100%;
        }

        .reset-card h3 {
            font-weight: bold;
            color: #28a745;
            margin-bottom: 1.2rem;
        }

        .form-label {
            font-weight: 600;
        }

        .footer-note {
            text-align: center;
            font-size: 0.9rem;
            color: #555;
            margin-top: 1rem;
        }

        .password-toggle {
            position: absolute;
            right: 15px;
            top: 10px;
            cursor: pointer;
            color: #666;
        }

        .position-relative {
            position: relative;
        }

        #strengthMessage {
            font-size: 0.85rem;
            margin-top: 5px;
        }
    </style>
</head>
<body>

<div class="reset-card">
    <div class="text-start mb-3">
        <a href="${pageContext.request.contextPath}/user/login" class="btn btn-outline-secondary btn-sm">🔙 Back to Login</a>
    </div>

    <h3 class="text-center">🔐 Reset Your Password</h3>
    <p class="text-muted text-center">Enter and confirm your new password.</p>

    <form method="post" action="resetPassword" onsubmit="return validatePasswords();">
        <!-- New Password -->
        <div class="mb-3 position-relative">
            <label class="form-label">New Password</label>
            <input type="password" name="password" id="password" class="form-control" placeholder="Enter new password" required onkeyup="checkStrength(this.value)" />
            <i class="bi bi-eye-slash-fill password-toggle" onclick="togglePassword('password', this)"></i>
            <div id="strengthMessage" class="text-muted"></div>
        </div>

        <!-- Confirm Password -->
        <div class="mb-3 position-relative">
            <label class="form-label">Confirm Password</label>
            <input type="password" id="confirmPassword" class="form-control" placeholder="Re-enter new password" required />
            <i class="bi bi-eye-slash-fill password-toggle" onclick="togglePassword('confirmPassword', this)"></i>
        </div>

        <button type="submit" class="btn btn-success w-100">✅ Update Password</button>
    </form>

    <div class="footer-note">
        Choose a strong password with mix of letters, numbers & symbols.
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

<!-- JS: Password toggle & validation -->
<script>
    function togglePassword(fieldId, icon) {
        const field = document.getElementById(fieldId);
        if (field.type === "password") {
            field.type = "text";
            icon.classList.remove("bi-eye-slash-fill");
            icon.classList.add("bi-eye-fill");
        } else {
            field.type = "password";
            icon.classList.remove("bi-eye-fill");
            icon.classList.add("bi-eye-slash-fill");
        }
    }

    function validatePasswords() {
        const pwd = document.getElementById("password").value;
        const confirmPwd = document.getElementById("confirmPassword").value;
        if (pwd !== confirmPwd) {
            alert("❌ Passwords do not match!");
            return false;
        }
        return true;
    }

    function checkStrength(password) {
        const msg = document.getElementById("strengthMessage");
        if (password.length < 6) {
            msg.textContent = "Weak password (min 6 characters)";
            msg.style.color = "red";
        } else if (!/[A-Z]/.test(password) || !/[0-9]/.test(password)) {
            msg.textContent = "Moderate: Use capital letters and numbers";
            msg.style.color = "orange";
        } else if (!/[!@#$%^&*]/.test(password)) {
            msg.textContent = "Strong: Add a symbol (!@#$)";
            msg.style.color = "blue";
        } else {
            msg.textContent = "✅ Excellent password!";
            msg.style.color = "green";
        }
    }
</script>

</body>
</html>
