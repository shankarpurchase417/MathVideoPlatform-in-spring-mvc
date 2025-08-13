<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page isELIgnored="false" %>
<%@ page session="true" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Pay with Razorpay</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    
    <script src="https://checkout.razorpay.com/v1/checkout.js"></script>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
    
    <style>
        body {
            background: url('https://images.unsplash.com/photo-1584697964154-6f43a0a7a1b4') no-repeat center center fixed;
            background-size: cover;
            min-height: 100vh;
        }
        .payment-container {
            max-width: 500px;
            margin: 5% auto;
            background-color: rgba(255, 255, 255, 0.97);
            padding: 2rem;
            border-radius: 15px;
            box-shadow: 0 8px 30px rgba(0, 0, 0, 0.2);
        }
        .payment-container h3 {
            font-weight: bold;
            color: #0d6efd;
            text-align: center;
            margin-bottom: 30px;
        }
        .details {
            font-size: 1.1rem;
            margin-bottom: 20px;
        }
        .btn-pay, .btn-back {
            width: 100%;
            padding: 10px;
            font-size: 1.2rem;
            margin-bottom: 10px;
        }
    </style>
</head>
<body>

<%
    String classLevel = request.getParameter("class");
double amount = (double) request.getAttribute("amount");
    
    int amountInPaise = (int)(amount * 100);
    String userName = (String) session.getAttribute("userName");
    String email = (String) session.getAttribute("userEmail");
%>

<!-- Payment Card -->
<div class="payment-container">
    <h3>🔐 Secure Payment</h3>
    
    <div class="details">
        <p><strong>Class:</strong> <%= classLevel %></p>
        <p><strong>Amount:</strong> ₹<%= amount %> INR</p>
        <p><strong>User:</strong> <%= userName %></p>
        <p><strong>Email:</strong> <%= email %></p>
    </div>

    <button id="payBtn" class="btn btn-primary btn-pay">Pay Now with Razorpay</button>

    <!-- Back to Dashboard Button -->
    <a href="${pageContext.request.contextPath}/user/dashboard" class="btn btn-outline-secondary btn-back">← Back to Dashboard</a>
</div>

<!-- Razorpay Script -->
<script>
document.getElementById('payBtn').onclick = function (e) {
    var options = {
        "key": "rzp_test_cmsgJBXhaTTYHW",
        "amount": "<%= amountInPaise %>", 
        "currency": "INR",
        "name": "Math Video Platform",
        "description": "Payment for <%= classLevel %>",
        "handler": function (response){
            window.location.href = "confirm?paymentId=" + response.razorpay_payment_id + "&classLevel=<%= classLevel %>&amount=<%= amount %>";
        },
        "prefill": {
            "name": "<%= userName %>",
            "email": "<%= email %>"
        },
        "theme": {
            "color": "#0d6efd"
        }
    };
    var rzp = new Razorpay(options);
    rzp.open();
    e.preventDefault();
}
</script>

</body>
</html>

