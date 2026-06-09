<%@ page import="java.net.URLDecoder" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Deposit - Bank Management System</title>

    <!-- Inter Font (Professional & Clean) -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Inter', sans-serif;
            background: linear-gradient(135deg, #6e8efb 0%, #a777e6 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 16px;
            color: #1a1a1a;
        }

        /* Floating Blobs (Subtle & Elegant) */
        .blob {
            position: absolute;
            border-radius: 50%;
            background: rgba(255, 255, 255, 0.08);
            filter: blur(50px);
            pointer-events: none;
            animation: float 18s infinite ease-in-out;
        }
        .blob:nth-child(1) { width: 420px; height: 420px; top: -180px; left: -180px; animation-delay: 0s; }
        .blob:nth-child(2) { width: 320px; height: 320px; bottom: -140px; right: -140px; animation-delay: 6s; }
        .blob:nth-child(3) { width: 220px; height: 220px; top: 35%; left: 12%; animation-delay: 10s; }
        @keyframes float {
            0%, 100% { transform: translateY(0) rotate(0deg); }
            50% { transform: translateY(-35px) rotate(12deg); }
        }

        /* Professional Card */
        .card {
            background: #ffffff;
            width: 100%;
            max-width: 440px;
            border-radius: 28px;
            padding: 40px 32px;
            box-shadow: 0 24px 48px rgba(0, 0, 0, 0.12);
            text-align: center;
            position: relative;
            z-index: 10;
        }

        h2 {
            font-size: 30px;
            font-weight: 700;
            color: #1a1a1a;
            margin-bottom: 8px;
            letter-spacing: -0.5px;
        }

        .subtitle {
            font-size: 16px;
            color: #666666;
            margin-bottom: 32px;
            font-weight: 500;
        }

        /* Success / Error Message */
        .msg {
            padding: 16px 20px;
            border-radius: 18px;
            font-weight: 600;
            font-size: 15px;
            margin: 24px 0;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            line-height: 1.4;
        }
        .success {
            background: #d4edda;
            color: #155724;
            border: 1.5px solid #c3e6cb;
        }
        .error {
            background: #f8d7da;
            color: #721c24;
            border: 1.5px solid #f5c6cb;
        }

        /* Input Group */
        .input-group {
            position: relative;
            margin-bottom: 28px;
        }
        .input-group input {
            width: 100%;
            padding: 18px 18px 18px 52px;
            font-size: 18px;
            font-weight: 500;
            border: 2px solid #e5e5e5;
            border-radius: 18px;
            background: #fcfcfc;
            transition: all 0.3s ease;
            color: #1a1a1a;
        }
        .input-group input::placeholder {
            color: #999999;
            font-weight: 500;
        }
        .input-group input:focus {
            outline: none;
            border-color: #6e8efb;
            background: #ffffff;
            box-shadow: 0 0 0 5px rgba(110, 142, 251, 0.18);
        }
        .input-group i {
            position: absolute;
            left: 18px;
            top: 50%;
            transform: translateY(-50%);
            color: #888888;
            font-size: 19px;
        }

        /* Deposit Button */
        .btn-deposit {
            width: 100%;
            padding: 17px;
            background: #27ae60;
            color: white;
            font-size: 17px;
            font-weight: 600;
            border: none;
            border-radius: 50px;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            transition: all 0.3s ease;
            box-shadow: 0 6px 16px rgba(39, 174, 96, 0.32);
            margin-top: 8px;
        }
        .btn-deposit:hover {
            background: #219150;
            transform: translateY(-2px);
            box-shadow: 0 10px 22px rgba(39, 174, 96, 0.42);
        }

        /* Back Link */
        .back-link {
            display: block;
            margin-top: 28px;
            color: #6e8efb;
            text-decoration: none;
            font-size: 15px;
            font-weight: 600;
            letter-spacing: 0.3px;
        }
        .back-link:hover {
            text-decoration: underline;
        }

        /* Footer */
        footer {
            position: absolute;
            bottom: 16px;
            left: 50%;
            transform: translateX(-50%);
            font-size: 13px;
            color: rgba(255, 255, 255, 0.75);
            font-weight: 500;
        }

        @media (max-width: 480px) {
            .card { padding: 32px 24px; border-radius: 24px; }
            h2 { font-size: 26px; }
            .input-group input { padding: 16px 16px 16px 48px; font-size: 17px; }
            .btn-deposit { padding: 16px; font-size: 16px; }
        }
    </style>
</head>
<body>

    <!-- Floating Blobs -->
    <div class="blob"></div>
    <div class="blob"></div>
    <div class="blob"></div>

    <div class="card">
        <h2>Deposit Money</h2>
        <p class="subtitle">Add funds to your account securely</p>

        <%
            String msg = request.getParameter("msg");
            String error = request.getParameter("error");

            if (msg != null && !msg.isEmpty()) {
                msg = URLDecoder.decode(msg, "UTF-8");
        %>
            <div class="msg success">
                <i class="fas fa-check-circle"></i> <%= msg %>
            </div>
        <%
            } else if (error != null && !error.isEmpty()) {
                error = URLDecoder.decode(error, "UTF-8");
        %>
            <div class="msg error">
                <i class="fas fa-exclamation-triangle"></i> <%= error %>
            </div>
        <%
            }
        %>

        <form action="deposit" method="post">
            <div class="input-group">
                <i class="fas fa-rupee-sign"></i>
                <input type="text"
                       name="amount"
                       placeholder="Enter amount (e.g. 1000.50)"
                       required
                       pattern="[0-9]+(\.[0-9]{1,2})?"
                       title="Enter a valid amount (e.g. 1000 or 1000.50)">
            </div>

            <button type="submit" class="btn-deposit">
                <i class="fas fa-plus-circle"></i> Deposit Now
            </button>
        </form>

        <a href="dashboard.jsp" class="back-link">
            ← Back to Dashboard
        </a>
    </div>

    <footer>
        &copy; <%= new java.util.Date().getYear() + 1900 %> Bank Management System
    </footer>

</body>
</html>