<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page isELIgnored="false" %>
<%@ page import="com.mathplatform.model.Payment" %>
<%@ page session="true" %>
<!DOCTYPE html>
<html>
<head>
    <title>Payment Receipt</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <!-- ✅ Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>

    <!-- ✅ jsPDF & html2canvas (Client-side PDF Generator) -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.5.1/jspdf.legacy.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/html2canvas/1.4.1/html2canvas.min.js"></script>

    <style>
        body {
            background-color: #f8f9fa;
        }
        .receipt-container {
            max-width: 650px;
            margin: 5% auto;
            background: #ffffff;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
        }
        .receipt-container h2 {
            color: #198754;
            font-weight: bold;
            text-align: center;
            margin-bottom: 25px;
        }
        .receipt-detail p {
            font-size: 1.05rem;
            margin-bottom: 12px;
        }
        .btn-group {
            display: flex;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 10px;
            margin-top: 25px;
        }
        .label {
            color: #6c757d;
            font-weight: bold;
        }
    </style>
</head>
<body>

<div class="receipt-container" id="receiptDiv">
    <h2>🧾 Payment Receipt</h2>

    <%
        Payment p = (Payment) session.getAttribute("lastPayment");
        String userName = (String) session.getAttribute("userName");
        if (p == null) {
    %>
        <p class="text-danger">No payment details found in session.</p>
    <%
        } else {
    %>

    <div class="receipt-detail">
        <p><span class="label">Name:</span> <span id="userName"><%= userName %></span></p>
        <p><span class="label">Class:</span> <span id="classLevel"><%= p.getClassLevel() %></span></p>
        <p><span class="label">Amount Paid:</span> ₹<%= p.getAmount() %></p>
        <p><span class="label">Status:</span> <%= p.getStatus() %></p>
        <p><span class="label">Payment Time:</span> <%= p.getPaymentTime() %></p>
        <p><span class="label">Razorpay Payment ID:</span> <%= p.getGatewayPaymentId() %></p>
    </div>

    <div class="btn-group">
        <button type="button" onclick="printPDF()" class="btn btn-primary w-100">🖨️ Print Receipt</button>
        <button type="button" onclick="downloadPDF()" class="btn btn-danger w-100">📥 Download PDF</button>

        <a href="${pageContext.request.contextPath}/user/dashboard" class="btn btn-success w-100">🏠 Back to Dashboard</a>
    </div>

    <div class="text-center mt-3">
        <small class="text-muted">Thank you for your payment. You can now access your paid videos from the dashboard.</small>
    </div>

    <%
        }
    %>
</div>

<!-- ✅ JavaScript for Print and PDF Download -->
<!-- ✅ jsPDF + html2canvas (MUST be included before usage) -->

<script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.5.1/jspdf.umd.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/html2canvas/1.4.1/html2canvas.min.js"></script>

<script>
async function downloadPDF() {
    const receiptElement = document.getElementById("receiptDiv");
    const userName = document.getElementById("userName")?.innerText || "User";
    const classLevel = document.getElementById("classLevel")?.innerText || "Class";

    // Use html2canvas to take a screenshot of the receipt
    html2canvas(receiptElement).then(function(canvas) {
        const imgData = canvas.toDataURL('image/png');
        const pdf = new jspdf.jsPDF('p', 'mm', 'a4');
        
        const pageWidth = pdf.internal.pageSize.getWidth();
        const pageHeight = pdf.internal.pageSize.getHeight();
        const imgProps = pdf.getImageProperties(imgData);
        const pdfWidth = pageWidth - 20;
        const pdfHeight = (imgProps.height * pdfWidth) / imgProps.width;

        pdf.addImage(imgData, 'PNG', 10, 10, pdfWidth, pdfHeight);
        pdf.save(`Receipt-${userName}-${classLevel}.pdf`);
    });
}
</script>


</body>
</html>





