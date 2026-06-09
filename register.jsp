<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register - Bank Management System</title>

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
            color: #fff;
            position: relative;
            overflow: hidden;
        }

        /* Floating Background Circles */
        .bg-circle {
            position: absolute;
            border-radius: 50%;
            background: rgba(255, 255, 255, 0.1);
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

        .register-container {
            background: rgba(255, 255, 255, 0.15);
            backdrop-filter: blur(12px);
            -webkit-backdrop-filter: blur(12px);
            padding: 2.5rem;
            border-radius: 20px;
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);
            width: 100%;
            max-width: 460px;
            border: 1px solid rgba(255, 255, 255, 0.2);
            z-index: 10;
        }

        h2 {
            font-weight: 700;
            font-size: 2rem;
            margin-bottom: 1.5rem;
            text-align: center;
            text-shadow: 0 2px 5px rgba(0, 0, 0, 0.2);
        }

        .form-group {
            position: relative;
            margin-bottom: 1.5rem;
        }

        .form-group input {
            width: 100%;
            padding: 0.9rem 1rem 0.9rem 2.8rem;
            font-size: 1rem;
            border: none;
            border-radius: 50px;
            background: rgba(255, 255, 255, 0.25);
            color: #fff;
            backdrop-filter: blur(5px);
            transition: all 0.3s ease;
        }

        .form-group input::placeholder {
            color: rgba(255, 255, 255, 0.7);
        }

        .form-group input:focus {
            outline: none;
            background: rgba(255, 255, 255, 0.35);
            box-shadow: 0 0 0 3px rgba(255, 255, 255, 0.3);
        }

        .form-group i:not(.toggle-password) {
            position: absolute;
            left: 1rem;
            top: 50%;
            transform: translateY(-50%);
            color: rgba(255, 255, 255, 0.8);
            font-size: 1.1rem;
            z-index: 1;
        }

        /* Password Toggle Icon */
        .toggle-password {
            position: absolute;
            right: 1rem;
            top: 50%;
            transform: translateY(-50%);
            color: rgba(255, 255, 255, 0.8);
            font-size: 1.1rem;
            cursor: pointer;
            transition: color 0.2s ease;
            z-index: 2;
        }

        .toggle-password:hover {
            color: #fff;
        }

        /* Password Strength Meter */
        .password-strength {
            margin-top: 0.5rem;
            height: 6px;
            border-radius: 3px;
            background: rgba(255, 255, 255, 0.2);
            overflow: hidden;
            transition: all 0.3s ease;
        }

        .strength-bar {
            height: 100%;
            width: 0;
            transition: width 0.3s ease, background 0.3s ease;
        }

        .strength-text {
            font-size: 0.85rem;
            margin-top: 0.4rem;
            opacity: 0.9;
            text-align: left;
            display: flex;
            align-items: center;
            gap: 0.4rem;
        }

        .strength-weak { background: #f56565; }
        .strength-fair { background: #ed8936; }
        .strength-good { background: #48bb78; }
        .strength-strong { background: #38b2ac; }

        .btn-register {
            width: 100%;
            padding: 0.9rem;
            font-size: 1.1rem;
            font-weight: 600;
            background: #ff6b6b;
            color: white;
            border: none;
            border-radius: 50px;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 8px 20px rgba(255, 107, 107, 0.3);
            margin-top: 1.5rem;
        }

        .btn-register:hover {
            background: #ff5252;
            transform: translateY(-3px);
            box-shadow: 0 12px 25px rgba(255, 107, 107, 0.4);
        }

        .success, .error {
            padding: 0.75rem 1rem;
            border-radius: 10px;
            margin: 1rem 0;
            font-size: 0.95rem;
            text-align: center;
            border: 1px solid;
        }

        .success {
            background: rgba(72, 187, 120, 0.2);
            color: #48bb78;
            border-color: rgba(72, 187, 120, 0.4);
        }

        .error {
            background: rgba(245, 101, 101, 0.2);
            color: #f56565;
            border-color: rgba(245, 101, 101, 0.4);
        }

        .back-link {
            display: block;
            margin-top: 1.5rem;
            color: rgba(255, 255, 255, 0.8);
            text-decoration: none;
            font-size: 0.95rem;
            transition: color 0.3s ease;
            text-align: center;
        }

        .back-link:hover {
            color: #fff;
            text-decoration: underline;
        }

        footer {
            position: absolute;
            bottom: 20px;
            left: 50%;
            transform: translateX(-50%);
            font-size: 0.9rem;
            opacity: 0.7;
        }

        @media (max-width: 576px) {
            .register-container {
                margin: 1rem;
                padding: 2rem;
            }
            h2 { font-size: 1.7rem; }
        }
    </style>
</head>
<body>

    <!-- Floating Background Circles -->
    <div class="bg-circle"></div>
    <div class="bg-circle"></div>
    <div class="bg-circle"></div>

    <div class="register-container">
        <h2>Register New Account</h2>

        <form action="register" method="post">
            <div class="form-group">
                <i class="fas fa-user"></i>
                <input type="text" name="holder" placeholder="Full Name" required>
            </div>

            <div class="form-group">
                <i class="fas fa-lock"></i>
                <input type="password" name="pass" id="password" placeholder="Password" required>
                <i class="fas fa-eye toggle-password" id="togglePassword"></i>
            </div>

            <!-- Password Strength Meter -->
            <div class="password-strength">
                <div class="strength-bar" id="strengthBar"></div>
            </div>
            <div class="strength-text" id="strengthText">
                <i class="fas fa-info-circle"></i> Enter a strong password
            </div>

            <div class="form-group">
                <i class="fas fa-rupee-sign"></i>
                <input type="number" name="balance" placeholder="Initial Balance" value="0" min="0" step="0.01" required>
            </div>

            <button type="submit" class="btn-register">
                <i class="fas fa-user-plus"></i> Register
            </button>
        </form>

        <!-- Success / Error Messages -->
        <% 
            String success = request.getParameter("success");
            String error = request.getParameter("error");
            if (success != null) { 
        %>
            <div class="success">
                <i class="fas fa-check-circle"></i> Account created successfully!
            </div>
        <% } else if (error != null) { %>
            <div class="error">
                <i class="fas fa-exclamation-triangle"></i> Registration failed. Try again.
            </div>
        <% } %>

        <a href="index.jsp" class="back-link">
            <i class="fas fa-arrow-left"></i> Back to Home
        </a>
    </div>

    <footer>
        &copy; <%= new java.util.Date().getYear() + 1900 %> Bank Management System
    </footer>

    <!-- Bootstrap JS + Password Scripts -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Password visibility toggle
        const togglePassword = document.getElementById('togglePassword');
        const passwordField = document.getElementById('password');
        const strengthBar = document.getElementById('strengthBar');
        const strengthText = document.getElementById('strengthText');

        togglePassword.addEventListener('click', function () {
            const type = passwordField.getAttribute('type') === 'password' ? 'text' : 'password';
            passwordField.setAttribute('type', type);
            this.classList.toggle('fa-eye');
            this.classList.toggle('fa-eye-slash');
        });

        // Password strength checker
        passwordField.addEventListener('input', function () {
            const password = passwordField.value;
            let strength = 0;
            let feedback = '';

            // Criteria
            if (password.length >= 8) strength++;
            if (password.match(/[a-z]/) && password.match(/[A-Z]/)) strength++;
            if (password.match(/[0-9]/)) strength++;
            if (password.match(/[^a-zA-Z0-9]/)) strength++;

            // Update bar width
            strengthBar.style.width = (strength * 25) + '%';

            // Update color and text
            if (strength === 0) {
                strengthBar.className = 'strength-bar';
                strengthText.innerHTML = '<i class="fas fa-info-circle"></i> Enter a password';
            } else if (strength === 1) {
                strengthBar.className = 'strength-bar strength-weak';
                strengthText.innerHTML = '<i class="fas fa-times-circle"></i> Weak - Use letters, numbers, and symbols';
            } else if (strength === 2) {
                strengthBar.className = 'strength-bar strength-fair';
                strengthText.innerHTML = '<i class="fas fa-exclamation-circle"></i> Fair - Add uppercase and symbols';
            } else if (strength === 3) {
                strengthBar.className = 'strength-bar strength-good';
                strengthText.innerHTML = '<i class="fas fa-check-circle"></i> Good - Almost there!';
            } else if (strength === 4) {
                strengthBar.className = 'strength-bar strength-strong';
                strengthText.innerHTML = '<i class="fas fa-shield-alt"></i> Strong - Excellent password!';
            }
        });
    </script>
</body>
</html>