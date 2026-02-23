<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mphasis Cafeteria - Reset Password</title>
   
    <!-- Bootstrap 5 CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
   
    <!-- FontAwesome CDN -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
   
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
   
    <style>
        :root {
            /* Colors from reference image */
            --primary-purple: #7C5CDB;
            --primary-pink: #E84393;
            --accent-cyan: #4FD1C5;
            --dark-bg: #1E1E2E;
            --card-bg: rgba(255, 255, 255, 0.9);
            --shadow-soft: 0 8px 32px rgba(0, 0, 0, 0.3);
            --shadow-hover: 0 16px 48px rgba(124, 92, 219, 0.4);
            --gradient-purple-pink: linear-gradient(135deg, #7C5CDB, #E84393);
        }
       
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
       
        html, body {
            height: 100%;
            width: 100%;
        }
       
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 50%, #f093fb 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            position: relative;
            overflow: hidden;
            padding: 2rem;
        }
       
        /* Animated Background Orbs */
        body::before {
            content: '';
            position: fixed;
            top: -50%;
            right: -20%;
            width: 100%;
            height: 100%;
            background: radial-gradient(circle, rgba(232, 67, 147, 0.3) 0%, transparent 70%);
            animation: float 20s ease-in-out infinite;
            pointer-events: none;
            z-index: 0;
        }
       
        body::after {
            content: '';
            position: fixed;
            bottom: -50%;
            left: -20%;
            width: 100%;
            height: 100%;
            background: radial-gradient(circle, rgba(79, 209, 197, 0.25) 0%, transparent 70%);
            animation: float 25s ease-in-out infinite reverse;
            pointer-events: none;
            z-index: 0;
        }
       
        @keyframes float {
            0%, 100% {
                transform: translate(0, 0) scale(1);
            }
            33% {
                transform: translate(30px, -30px) scale(1.1);
            }
            66% {
                transform: translate(-20px, 20px) scale(0.9);
            }
        }
       
        /* Additional Floating Orbs */
        .orb {
            position: fixed;
            border-radius: 50%;
            pointer-events: none;
            z-index: 0;
        }
       
        .orb-1 {
            width: 400px;
            height: 400px;
            background: radial-gradient(circle, rgba(124, 92, 219, 0.2) 0%, transparent 70%);
            top: 10%;
            left: 10%;
            animation: float 18s ease-in-out infinite;
        }
       
        .orb-2 {
            width: 300px;
            height: 300px;
            background: radial-gradient(circle, rgba(232, 67, 147, 0.25) 0%, transparent 70%);
            bottom: 15%;
            right: 15%;
            animation: float 22s ease-in-out infinite reverse;
        }
       
        .orb-3 {
            width: 250px;
            height: 250px;
            background: radial-gradient(circle, rgba(79, 209, 197, 0.2) 0%, transparent 70%);
            top: 50%;
            right: 20%;
            animation: float 16s ease-in-out infinite;
        }
       
        /* Login Container */
        .login-container {
            position: relative;
            z-index: 10;
            width: 100%;
            max-width: 520px;
            animation: slideUp 0.8s ease-out;
        }
       
        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
       
        /* Login Card */
        .login-card {
            background: var(--card-bg);
            backdrop-filter: blur(20px);
            border-radius: 28px;
            padding: 3rem 2.5rem;
            box-shadow: var(--shadow-soft);
            border: 2px solid rgba(255, 255, 255, 0.3);
            position: relative;
            overflow: hidden;
        }
       
        .login-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 6px;
            background: var(--gradient-purple-pink);
        }
       
        /* Logo Section */
        .logo-section {
            text-align: center;
            margin-bottom: 2rem;
        }
       
        .logo-image {
            max-width: 180px;
            height: auto;
            margin-bottom: 1.5rem;
            filter: drop-shadow(0 4px 12px rgba(124, 92, 219, 0.2));
        }
       
        .app-title {
            font-size: 1.75rem;
            font-weight: 700;
            background: var(--gradient-purple-pink);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            margin-bottom: 0.5rem;
        }
       
        .subtitle {
            color: #6c757d;
            font-size: 0.95rem;
            font-weight: 400;
            margin-bottom: 1.5rem;
        }
       
        /* Alert Messages */
        .error-message {
            margin-bottom: 1.5rem;
            min-height: 20px;
        }
       
        .alert {
            border-radius: 14px;
            padding: 1rem 1.25rem;
            font-size: 0.9rem;
            font-weight: 500;
            display: flex;
            align-items: center;
            gap: 0.75rem;
            animation: slideIn 0.5s ease-out;
            margin-bottom: 0;
        }
       
        @keyframes slideIn {
            from {
                opacity: 0;
                transform: translateX(-20px);
            }
            to {
                opacity: 1;
                transform: translateX(0);
            }
        }
       
        .alert-danger {
            background: linear-gradient(135deg, rgba(239, 68, 68, 0.15), rgba(239, 68, 68, 0.1));
            border: 2px solid rgba(239, 68, 68, 0.4);
            color: #dc2626;
        }
       
        .alert-danger::before {
            content: '\f06a';
            font-family: 'Font Awesome 6 Free';
            font-weight: 900;
            font-size: 1.25rem;
        }
       
        /* Form */
        .login-form {
            margin-bottom: 1.5rem;
        }
       
        .form-group {
            margin-bottom: 1.75rem;
        }
       
        .form-group label {
            display: block;
            font-weight: 600;
            color: #2d3748;
            margin-bottom: 0.75rem;
            font-size: 0.95rem;
        }
       
        /* Input Wrapper for Icons */
        .input-wrapper {
            position: relative;
        }
       
        .input-icon {
            position: absolute;
            left: 1.25rem;
            top: 50%;
            transform: translateY(-50%);
            color: var(--primary-purple);
            font-size: 1.1rem;
            pointer-events: none;
            z-index: 1;
        }
       
        .form-group input[type="number"],
        .form-group input[type="password"] {
            width: 100%;
            padding: 1rem 1.25rem 1rem 3.25rem;
            border: 2px solid rgba(124, 92, 219, 0.2);
            border-radius: 16px;
            font-size: 1rem;
            font-family: 'Poppins', sans-serif;
            color: #2d3748;
            background: rgba(255, 255, 255, 0.8);
            transition: all 0.3s ease;
        }
       
        .form-group input[type="number"]:focus,
        .form-group input[type="password"]:focus {
            outline: none;
            border-color: var(--primary-purple);
            background: white;
            box-shadow: 0 0 0 4px rgba(124, 92, 219, 0.1);
            transform: translateY(-2px);
        }
       
        .form-group input::placeholder {
            color: #a0aec0;
        }
       
        /* Password Requirements Box */
        .password-requirements {
            background: linear-gradient(135deg, rgba(79, 209, 197, 0.1), rgba(79, 209, 197, 0.05));
            border: 2px solid rgba(79, 209, 197, 0.3);
            border-radius: 14px;
            padding: 1rem 1.25rem;
            margin-bottom: 1.75rem;
        }
       
        .requirements-title {
            font-size: 0.9rem;
            font-weight: 600;
            color: #2d3748;
            margin-bottom: 0.75rem;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }
       
        .requirements-title i {
            color: var(--accent-cyan);
        }
       
        .requirements-list {
            list-style: none;
            padding: 0;
            margin: 0;
        }
       
        .requirements-list li {
            font-size: 0.85rem;
            color: #6c757d;
            padding: 0.25rem 0;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }
       
        .requirements-list li::before {
            content: '\f00c';
            font-family: 'Font Awesome 6 Free';
            font-weight: 900;
            color: var(--accent-cyan);
            font-size: 0.75rem;
        }
       
        /* Submit Button */
        .login-btn {
            width: 100%;
            padding: 1rem 2rem;
            background: var(--gradient-purple-pink);
            color: white;
            border: none;
            border-radius: 16px;
            font-weight: 600;
            font-size: 1.05rem;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 8px 24px rgba(124, 92, 219, 0.4);
            font-family: 'Poppins', sans-serif;
        }
       
        .login-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 12px 32px rgba(124, 92, 219, 0.6);
        }
       
        .login-btn:active {
            transform: translateY(-1px);
        }
       
        /* Back to Login Link */
        .forgot-password {
            text-align: center;
            margin-top: 1.5rem;
        }
       
        .forgot-password a {
            color: var(--primary-purple);
            text-decoration: none;
            font-weight: 600;
            font-size: 0.95rem;
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            transition: all 0.3s ease;
        }
       
        .forgot-password a:hover {
            color: var(--primary-pink);
            text-decoration: underline;
        }
       
        .forgot-password a::before {
            content: '\f060';
            font-family: 'Font Awesome 6 Free';
            font-weight: 900;
        }
       
        /* Responsive Design */
        @media (max-width: 768px) {
            body {
                padding: 1rem;
            }
           
            .login-card {
                padding: 2rem 1.5rem;
            }
           
            .logo-image {
                max-width: 140px;
            }
           
            .app-title {
                font-size: 1.5rem;
            }
           
            .form-group input[type="number"],
            .form-group input[type="password"] {
                padding: 0.875rem 1rem 0.875rem 3rem;
                font-size: 0.95rem;
            }
           
            .input-icon {
                left: 1rem;
                font-size: 1rem;
            }
        }
       
        /* Particle Effects */
        @keyframes particle-float {
            0%, 100% {
                transform: translateY(0) translateX(0);
                opacity: 0;
            }
            50% {
                opacity: 0.5;
            }
        }
       
        .particle {
            position: fixed;
            width: 4px;
            height: 4px;
            background: rgba(255, 255, 255, 0.5);
            border-radius: 50%;
            pointer-events: none;
            z-index: 1;
        }
    </style>
</head>
<body>
    <!-- Floating Orbs -->
    <div class="orb orb-1"></div>
    <div class="orb orb-2"></div>
    <div class="orb orb-3"></div>
   
    <!-- Login Container -->
    <div class="login-container">
        <div class="login-card">
           
            <!-- Logo Section -->
            <div class="logo-section">
                <img src="https://upload.wikimedia.org/wikipedia/commons/4/43/Mphasis_-_The_Next_Applied.png"
                     alt="Mphasis Logo"
                     class="logo-image">
            </div>
           
            <h1 class="app-title">Mphasis Cafeteria</h1>
            <p class="subtitle">Reset your password 🔐</p>

            <form class="login-form" action="Reset" method="post">

                <p class="error-message">
                    <%
                        String error = request.getParameter("error");

                        if ("notMphasisEmployee".equals(error)) {
                            out.print("<div class='alert alert-danger'>Employee ID is invalid</div>");
                        }
                        else if ("invalidPassword".equals(error)) {
                            out.print("<div class='alert alert-danger'>Password is invalid</div>");
                        }
                        else if ("updateFailed".equals(error)) {
                            out.print("<div class='alert alert-danger'>Password update failed</div>");
                        }
                        else if ("serverError".equals(error)) {
                            out.print("<div class='alert alert-danger'>Server is not responding. Please try again...!</div>");
                        }
                    %>
                </p>

                <div class="form-group">
                    <label for="employeeId">
                        <i class="fas fa-id-badge" style="color: var(--primary-purple); margin-right: 0.5rem;"></i>
                        Employee ID:
                    </label>
                    <div class="input-wrapper">
                        <i class="input-icon fas fa-user"></i>
                        <input type="number"
                               id="employeeId"
                               name="employeeId"
                               placeholder="Enter your Employee ID"
                               required>
                    </div>
                </div>

                <div class="form-group">
                    <label for="newPassword">
                        <i class="fas fa-lock" style="color: var(--primary-purple); margin-right: 0.5rem;"></i>
                        New Password:
                    </label>
                    <div class="input-wrapper">
                        <i class="input-icon fas fa-key"></i>
                        <input type="password"
                               id="newPassword"
                               name="newPassword"
                               placeholder="Enter your new password"
                               required>
                    </div>
                </div>

                <!-- Password Requirements Box -->
                <div class="password-requirements">
                    <div class="requirements-title">
                        <i class="fas fa-info-circle"></i>
                        <span>Password must contain:</span>
                    </div>
                    <ul class="requirements-list">
                        <li>Minimum 8 characters</li>
                        <li>One uppercase letter</li>
                        <li>One lowercase letter</li>
                        <li>One special character</li>
                        <li>One number</li>
                    </ul>
                </div>

                <div class="form-group">
                    <label for="confirmPassword">
                        <i class="fas fa-check-circle" style="color: var(--primary-purple); margin-right: 0.5rem;"></i>
                        Confirm Password:
                    </label>
                    <div class="input-wrapper">
                        <i class="input-icon fas fa-lock"></i>
                        <input type="password"
                               id="confirmPassword"
                               name="confirmPassword"
                               placeholder="Confirm your new password"
                               required>
                    </div>
                </div>

                <input type="submit" class="login-btn" value="Reset Password">

            </form>

            <div class="forgot-password">
                <a href="login.jsp">Back to Login</a>
            </div>

        </div>
    </div>
   
    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
   
    <!-- Auto-focus on Employee ID field -->
    <script>
        window.addEventListener('load', function() {
            var empIdField = document.getElementById('employeeId');
            if (empIdField && !document.querySelector('.alert')) {
                empIdField.focus();
            }
        });
       
        // Create Floating Particles
        function createParticles() {
            for (var i = 0; i < 15; i++) {
                var particle = document.createElement('div');
                particle.className = 'particle';
                particle.style.left = Math.random() * 100 + '%';
                particle.style.top = Math.random() * 100 + '%';
                particle.style.animation = 'particle-float ' + (3 + Math.random() * 4) + 's ease-in-out infinite';
                particle.style.animationDelay = Math.random() * 2 + 's';
                document.body.appendChild(particle);
            }
        }
       
        createParticles();
    </script>

</body>
</html>