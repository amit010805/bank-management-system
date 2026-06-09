<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.bank.model.Account" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - Bank Management System</title>

    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Poppins Font -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #2d3748;
            position: relative;
            overflow: hidden;
        }

        /* Floating Background Circles */
        .bg-circle {
            position: absolute;
            border-radius: 50%;
            background: rgba(255, 255, 255, 0.08);
            pointer-events: none;
            animation: float 15s infinite ease-in-out;
        }
        .bg-circle:nth-child(1) { width: 300px; height: 300px; top: -100px; left: -100px; animation-delay: 0s; }
        .bg-circle:nth-child(2) { width: 200px; height: 200px; bottom: -80px; right: -80px; animation-delay: 5s; }
        .bg-circle:nth-child(3) { width: 150px; height: 150px; top: 50%; left: 10%; animation-delay: 8s; }

        @keyframes float {
            0%, 100% { transform: translateY(0) rotate(0deg); }
            50% { transform: translateY(-30px) rotate(10deg); }
        }

        .dashboard-container {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(12px);
            -webkit-backdrop-filter: blur(12px);
            padding: 2.5rem;
            border-radius: 20px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.15);
            width: 100%;
            max-width: 540px;
            border: 1px solid rgba(255, 255, 255, 0.3);
            z-index: 10;
            text-align: center;
        }

        h1 {
            font-weight: 700;
            font-size: 2.2rem;
            color: #2d3748;
            margin-bottom: 0.5rem;
        }

        .greeting {
            font-size: 1.1rem;
            color: #4a5568;
            margin-bottom: 1.8rem;
            font-weight: 500;
        }

        .greeting strong {
            color: #2d3748;
            font-weight: 600;
        }

        /* Professional Info Cards */
        .info-card {
            background: #ffffff;
            border-radius: 16px;
            padding: 1.6rem;
            margin: 1.2rem 0;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.06);
            border: 1px solid #e2e8f0;
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }

        .info-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
        }

        .info-card .label {
            font-size: 0.95rem;
            color: #718096;
            margin-bottom: 0.6rem;
            font-weight: 500;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .info-card .value {
            font-size: 1.5rem;
            font-weight: 600;
            color: #2d3748;
        }

        .balance .value {
            font-size: 2rem !important;
            color: #27ae60 !important;
            font-weight: 700;
        }

        .balance .value::before {
            content: "₹";
            font-size: 1.8rem;
            margin-right: 4px;
            color: #27ae60;
        }

        .actions {
            display: flex;
            flex-wrap: wrap;
            gap: 1rem;
            justify-content: center;
            margin-top: 2rem;
        }

        .btn-action {
            flex: 1;
            min-width: 130px;
            padding: 0.9rem 1.2rem;
            font-size: 1rem;
            font-weight: 600;
            border-radius: 50px;
            text-decoration: none;
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.5rem;
            transition: all 0.3s ease;
            box-shadow: 0 6px 15px rgba(0, 0, 0, 0.15);
        }

        .btn-deposit { background: #27ae60; }
        .btn-withdraw { background: #e67e22; }
        .btn-logout { background: #e74c3c; }

        .btn-action:hover {
            transform: translateY(-4px);
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.22);
        }

        .success-msg {
            background: #d1f3e0;
            color: #0d8b47;
            padding: 1rem 1.2rem;
            border-radius: 12px;
            margin: 1.5rem 0;
            font-size: 1rem;
            font-weight: 500;
            border: 1px solid #a3e6c3;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.5rem;
        }

        .refresh-section {
            margin-top: 1.5rem;
            padding-top: 1.5rem;
            border-top: 1px dashed #cbd5e0;
        }

        .btn-refresh {
            background: #3182ce;
            color: white;
            padding: 0.8rem 2rem;
            font-size: 1rem;
            font-weight: 600;
            border-radius: 50px;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            margin-top: 0.8rem;
            box-shadow: 0 6px 15px rgba(49, 130, 206, 0.3);
            transition: all 0.3s ease;
        }

        .btn-refresh:hover {
            background: #2c6db8;
            transform: translateY(-3px);
            box-shadow: 0 10px 20px rgba(49, 130, 206, 0.4);
        }

        footer {
            position: absolute;
            bottom: 20px;
            left: 50%;
            transform: translateX(-50%);
            font-size: 0.85rem;
            color: rgba(255, 255, 255, 0.7);
            text-align: center;
        }

        @media (max-width: 576px) {
            .dashboard-container {
                margin: 1rem;
                padding: 2rem;
            }
            h1 { font-size: 1.9rem; }
            .actions { flex-direction: column; }
            .btn-action { width: 100%; }
            .info-card .value { font-size: 1.3rem; }
            .balance .value { font-size: 1.7rem !important; }
        }
    </style>
</head>
<body>

    <!-- Floating Background Circles -->
    <div class="bg-circle"></div>
    <div class="bg-circle"></div>
    <div class="bg-circle"></div>

    <%
        Account account = (Account) session.getAttribute("account");
        if (account == null) {
            response.sendRedirect("login.jsp");
            return;
        }
    %>

    <div class="dashboard-container">
        <h1>Bank Dashboard</h1>
        <p class="greeting">
            Welcome back, <strong><%= account.getHolderName() %></strong>!
        </p>

        <%
            String msg = request.getParameter("msg");
            if (msg != null && !msg.isEmpty()) {
        %>
            <div class="success-msg">
                <i class="fas fa-check-circle"></i> <%= msg %>
            </div>

            <div class="refresh-section">
                <p style="color: #4a5568; margin-bottom: 0.8rem; font-size: 0.95rem;">
                    Balance updated! Click below to refresh:
                </p>
                <a href="dashboard.jsp" class="btn-refresh">
                    <i class="fas fa-sync-alt"></i> Refresh Balance
                </a>
            </div>
        <%
            }
        %>

        <!-- Account Number Card -->
        <div class="info-card">
            <div class="label">
                <i class="fas fa-id-card"></i> Account Number
            </div>
            <div class="value"><%= account.getAccountNo() %></div>
        </div>

        <!-- Balance Card -->
        <div class="info-card balance">
            <div class="label">
                <i class="fas fa-wallet"></i> Available Balance
            </div>
            <div class="value"><%= String.format("%.2f", account.getBalance()) %></div>
        </div>

        <div class="actions">
            <a href="deposit.jsp" class="btn-action btn-deposit">
                <i class="fas fa-plus-circle"></i> Deposit
            </a>
            <a href="withdraw.jsp" class="btn-action btn-withdraw">
                <i class="fas fa-minus-circle"></i> Withdraw
            </a>
            <a href="logout.jsp" class="btn-action btn-logout">
                <i class="fas fa-sign-out-alt"></i> Logout
            </a>
        </div>
    </div>

    <footer>
        &copy; <%= new java.util.Date().getYear() + 1900 %> Bank Management System<br>
        Last Updated: <%= new java.text.SimpleDateFormat("dd MMM yyyy, hh:mm a").format(new java.util.Date()) %>
    </footer>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>