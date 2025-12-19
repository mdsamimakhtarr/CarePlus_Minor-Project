<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Admin Login - CarePlus+</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

        <style>
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }

            body {
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                min-height: 100vh;
                display: flex;
                flex-direction: column;
                background: linear-gradient(135deg, #0f2027, #203a43, #2c5364);
                color: #fff;
            }

            /* Enhanced Navbar */
            .navbar {
                position: sticky;
                top: 0;
                z-index: 1000;
                background: rgba(28, 28, 28, 0.95);
                backdrop-filter: blur(10px);
                transition: all 0.5s ease;
                border-bottom: 2px solid #00ffd5;
            }
            
            .navbar.scrolled {
                background: rgba(28, 28, 28, 0.98);
                box-shadow: 0 5px 20px rgba(0, 255, 213, 0.2);
            }
            
            .navbar-brand {
                font-weight: 800;
                font-size: 1.8rem;
                color: #00ffd5 !important;
                display: flex;
                align-items: center;
            }
            
            .navbar-brand i {
                margin-right: 10px;
                font-size: 1.8rem;
            }
            
            .nav-link {
                color: #fff !important;
                font-weight: 600;
                margin: 0 12px;
                padding: 8px 16px !important;
                border-radius: 20px;
                transition: all 0.3s ease;
                position: relative;
            }
            
            .nav-link:hover {
                color: #00ffd5 !important;
                transform: translateY(-2px);
            }
            
            .nav-link::before {
                content: '';
                position: absolute;
                bottom: 0;
                left: 50%;
                width: 0;
                height: 2px;
                background: #00ffd5;
                transition: all 0.3s ease;
                transform: translateX(-50%);
            }
            
            .nav-link:hover::before {
                width: 80%;
            }

            /* Enhanced Login Modal */
            .login-modal {
                display: flex;
                width: 85%;
                max-width: 1000px;
                height: 70vh;
                margin: 80px auto;
                border-radius: 25px;
                overflow: hidden;
                box-shadow: 0 20px 60px rgba(0, 0, 0, 0.7);
                background: #1c1c1c;
                border: 2px solid #00ffd5;
                transition: all 0.3s ease;
            }

            .login-modal:hover {
                transform: translateY(-5px);
                box-shadow: 0 25px 70px rgba(0, 255, 213, 0.3);
            }

            .login-left, .login-right {
                width: 50%;
                padding: 50px 40px;
                display: flex;
                flex-direction: column;
                justify-content: center;
                position: relative;
                overflow: hidden;
            }

            .login-left {
                background: linear-gradient(135deg, #2c2c2c, #1c1c1c);
                color: #fff;
            }

            .login-left::before {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                right: 0;
                height: 4px;
                background: linear-gradient(90deg, #00ffd5, #00695c);
            }

            .login-left h3 {
                color: #00ffd5;
                margin-bottom: 30px;
                text-align: center;
                font-weight: 700;
                font-size: 2.2rem;
            }

            .login-left h3 i {
                color: #ffd700;
                margin-right: 12px;
                font-size: 2rem;
                animation: pulse 2s infinite;
            }

            @keyframes pulse {
                0%, 100% { transform: scale(1); }
                50% { transform: scale(1.1); }
            }

            .form-group {
                margin-bottom: 20px;
                position: relative;
            }

            .form-label {
                color: #00ffd5;
                font-weight: 600;
                margin-bottom: 8px;
                display: block;
            }

            .login-left .form-control {
                border-radius: 12px;
                border: 2px solid #00ffd5;
                background-color: rgba(255, 255, 255, 0.05);
                color: #fff;
                padding: 14px 20px;
                font-size: 1rem;
                transition: all 0.3s ease;
            }

            .login-left .form-control:focus {
                background-color: rgba(255, 255, 255, 0.08);
                border-color: #ffd700;
                box-shadow: 0 0 0 0.2rem rgba(0, 255, 213, 0.25);
                color: #fff;
            }

            .login-left .form-control::placeholder {
                color: #aaa;
            }

            .input-icon {
                position: absolute;
                right: 20px;
                top: 50%;
                transform: translateY(-50%);
                color: #00ffd5;
                font-size: 1.1rem;
            }

            .btn-custom {
                background: linear-gradient(45deg, #00ffd5, #00695c);
                color: #1c1c1c;
                border: none;
                border-radius: 12px;
                font-weight: 700;
                padding: 14px;
                font-size: 1.1rem;
                transition: all 0.3s ease;
                margin-top: 20px;
                box-shadow: 0 4px 15px rgba(0, 255, 213, 0.3);
            }

            .btn-custom:hover {
                background: linear-gradient(45deg, #00e6c3, #005a4d);
                transform: translateY(-3px);
                box-shadow: 0 6px 20px rgba(0, 255, 213, 0.4);
                color: #1c1c1c;
            }

            .login-left a {
                color: #00ffd5;
                text-decoration: none;
                text-align: center;
                display: block;
                margin-top: 20px;
                font-weight: 600;
                transition: all 0.3s ease;
                position: relative;
            }

            .login-left a:hover {
                color: #ffd700;
                transform: translateX(5px);
            }

            .login-left a::after {
                content: '→';
                margin-left: 8px;
                transition: transform 0.3s ease;
            }

            .login-left a:hover::after {
                transform: translateX(3px);
            }

            .login-right {
                background: linear-gradient(135deg, #2f74c0, #1e4a82);
                color: #fff;
                text-align: center;
                justify-content: center;
                align-items: center;
                position: relative;
            }

            .login-right::before {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                right: 0;
                bottom: 0;
                background: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100" preserveAspectRatio="none"><path d="M0,0 L100,0 L100,100 Z" fill="rgba(255,255,255,0.1)"/></svg>');
                background-size: cover;
            }

            .login-right-content {
                position: relative;
                z-index: 2;
            }

            .login-right h4 {
                margin-bottom: 25px;
                font-weight: 700;
                font-size: 2rem;
                color: #ffd700;
            }

            .login-right p {
                font-size: 1.1rem;
                line-height: 1.6;
                margin-bottom: 30px;
                opacity: 0.9;
            }

            .features-list {
                text-align: left;
                margin-top: 30px;
            }

            .features-list li {
                margin-bottom: 12px;
                display: flex;
                align-items: center;
                font-size: 1rem;
            }

            .features-list i {
                color: #ffd700;
                margin-right: 10px;
                font-size: 1.1rem;
            }

            /* Alert Styling */
            .alert-danger {
                background: linear-gradient(45deg, #dc3545, #c82333);
                color: white;
                border: none;
                border-radius: 10px;
                margin-bottom: 25px;
                padding: 12px 20px;
                font-weight: 500;
            }

            /* Footer */
            footer {
                background: #0f2027;
                color: white;
                padding: 40px 20px;
                text-align: center;
                margin-top: auto;
                border-top: 2px solid #00ffd5;
            }

            footer a {
                color: #00ffd5;
                text-decoration: none;
                margin: 0 12px;
                font-weight: 600;
                transition: all 0.3s ease;
            }

            footer a:hover {
                color: #ffd700;
                text-decoration: underline;
            }

            /* Responsive Design */
            @media (max-width: 992px) {
                .login-modal {
                    width: 90%;
                    height: auto;
                    min-height: 70vh;
                }
                
                .login-left, .login-right {
                    padding: 40px 30px;
                }
            }

            @media (max-width: 768px) {
                .login-modal {
                    flex-direction: column;
                    width: 95%;
                    margin: 60px auto;
                }
                
                .login-left, .login-right {
                    width: 100%;
                    padding: 40px 30px;
                }
                
                .login-right {
                    padding: 40px 30px;
                }
                
                .navbar-brand {
                    font-size: 1.5rem;
                }
                
                .nav-link {
                    margin: 0 8px;
                    padding: 6px 12px !important;
                }
            }

            @media (max-width: 480px) {
                .login-left, .login-right {
                    padding: 30px 20px;
                }
                
                .login-left h3 {
                    font-size: 1.8rem;
                }
                
                .login-right h4 {
                    font-size: 1.6rem;
                }
            }
        </style>
    </head>
    <body>

        <!-- Enhanced Navbar -->
        <nav id="navbar" class="navbar navbar-expand-lg navbar-dark">
            <div class="container-fluid">
                <a class="navbar-brand" href="#">
                    <i class="fas fa-heartbeat"></i>CarePlus+ Admin
                </a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse" id="navbarNav">
                    <ul class="navbar-nav ms-auto">
                        <li class="nav-item"><a class="nav-link active" href="index.html">Home</a></li>
                        <li class="nav-item"><a class="nav-link" href="AdminLogin.jsp">Admin Login</a></li>
                    </ul>
                </div>
            </div>
        </nav>

        <!-- Enhanced Admin Login Section -->
        <div class="login-modal">
            <!-- Left: Login Form -->
            <div class="login-left">
                <h3><i class="fas fa-shield-alt"></i> Admin Login</h3>

                <% if (request.getAttribute("msg") != null) { %>
                    <div class="alert alert-danger text-center">
                        <i class="fas fa-exclamation-triangle me-2"></i><%= request.getAttribute("msg")%>
                    </div>
                <% } %>

                <form action="AdminLogin" method="post">
                    <div class="form-group">
                        <label class="form-label">Admin Email</label>
                        <input type="email" name="email" class="form-control" placeholder="Enter admin email address" required>
                        <i class="fas fa-envelope input-icon"></i>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label">Password</label>
                        <input type="password" name="password" class="form-control" placeholder="Enter your password" required>
                        <i class="fas fa-lock input-icon"></i>
                    </div>
                    
                    <button type="submit" class="btn btn-custom w-100">
                        <i class="fas fa-sign-in-alt me-2"></i>Admin Login
                    </button>
                </form>

                <a href="login.jsp">
                    <i class="fas fa-arrow-left me-2"></i>Back to User Login
                </a>
            </div>

            <!-- Right: Admin Features -->
            <div class="login-right">
                <div class="login-right-content">
                    <h4>Admin Dashboard</h4>
                    <p>Access the administrative panel to manage healthcare operations and user services.</p>
                    
                    <div class="features-list">
                        <li><i class="fas fa-users-cog"></i> User Management</li>
                        <li><i class="fas fa-calendar-check"></i> Appointment Oversight</li>
                        <li><i class="fas fa-pills"></i> Medicine Orders Management</li>
                        <li><i class="fas fa-flask"></i> Lab Test Requests</li>
                        <li><i class="fas fa-ambulance"></i> Emergency Requests</li>
                        <li><i class="fas fa-chart-bar"></i> Analytics & Reports</li>
                    </div>
                </div>
            </div>
        </div>

        <!-- Footer -->
        <footer>
            <p>© 2025 CarePlus+. All Rights Reserved.</p>
            <p>
                <a href="#"><i class="fab fa-facebook me-1"></i>Facebook</a> | 
                <a href="#"><i class="fab fa-instagram me-1"></i>Instagram</a> | 
                <a href="#"><i class="fab fa-twitter me-1"></i>Twitter</a> | 
                <a href="#"><i class="fab fa-linkedin me-1"></i>LinkedIn</a>
            </p>
        </footer>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
        <script>
            // Navbar scroll effect
            const navbar = document.getElementById("navbar");
            window.addEventListener("scroll", () => {
                if (window.scrollY > 50) {
                    navbar.classList.add("scrolled");
                } else {
                    navbar.classList.remove("scrolled");
                }
            });

            // Add loading animation to login button
            document.querySelector('form').addEventListener('submit', function(e) {
                const btn = this.querySelector('.btn-custom');
                const originalText = btn.innerHTML;
                btn.innerHTML = '<i class="fas fa-spinner fa-spin me-2"></i>Authenticating...';
                btn.disabled = true;
                
                setTimeout(() => {
                    btn.innerHTML = originalText;
                    btn.disabled = false;
                }, 2000);
            });
        </script>
    </body>
</html>