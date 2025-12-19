<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Register - CarePlus+</title>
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

            /* Enhanced Register Modal */
            .register-modal {
                display: flex;
                width: 120%;
                max-width: 1000px;
                height: 90vh;
                margin: 80px auto;
                border-radius: 25px;
                overflow: hidden;
                box-shadow: 0 20px 60px rgba(0, 0, 0, 0.7);
                background: #1c1c1c;
                border: 2px solid #00ffd5;
                transition: all 0.3s ease;
            }

            .register-modal:hover {
                transform: translateY(-5px);
                box-shadow: 0 25px 70px rgba(0, 255, 213, 0.3);
            }

            .register-left, .register-right {
                width: 50%;
                padding: 50px 40px;
                display: flex;
                flex-direction: column;
                justify-content: center;
                position: relative;
                overflow: hidden;
            }

            .register-left {
                background: linear-gradient(135deg, #2c2c2c, #1c1c1c);
                color: #fff;
            }

            .register-left::before {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                right: 0;
                height: 4px;
                background: linear-gradient(90deg, #00ffd5, #00695c);
            }

            .register-left h3 {
                color: #00ffd5;
                margin-bottom: 30px;
                text-align: center;
                font-weight: 700;
                font-size: 2.2rem;
            }

            .register-left h3 i {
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

            .register-left .form-control {
                border-radius: 12px;
                border: 2px solid #00ffd5;
                background-color: rgba(255, 255, 255, 0.05);
                color: #fff;
                padding: 14px 20px;
                font-size: 1rem;
                transition: all 0.3s ease;
            }

            .register-left .form-control:focus {
                background-color: rgba(255, 255, 255, 0.08);
                border-color: #ffd700;
                box-shadow: 0 0 0 0.2rem rgba(0, 255, 213, 0.25);
                color: #fff;
            }

            .register-left .form-control::placeholder {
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

            .register-left a {
                color: #00ffd5;
                text-decoration: none;
                text-align: center;
                display: block;
                margin-top: 20px;
                font-weight: 600;
                transition: all 0.3s ease;
                position: relative;
            }

            .register-left a:hover {
                color: #ffd700;
                transform: translateX(5px);
            }

            .register-left a::after {
                content: '→';
                margin-left: 8px;
                transition: transform 0.3s ease;
            }

            .register-left a:hover::after {
                transform: translateX(3px);
            }

            .register-right {
                background: linear-gradient(135deg, #2f74c0, #1e4a82);
                color: #fff;
                text-align: center;
                justify-content: center;
                align-items: center;
                position: relative;
            }

            .register-right::before {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                right: 0;
                bottom: 0;
                background: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100" preserveAspectRatio="none"><path d="M0,0 L100,0 L100,100 Z" fill="rgba(255,255,255,0.1)"/></svg>');
                background-size: cover;
            }

            .register-right-content {
                position: relative;
                z-index: 2;
            }

            .register-right h4 {
                margin-bottom: 25px;
                font-weight: 700;
                font-size: 2rem;
                color: #ffd700;
            }

            .register-right p {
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

            /* Validation Styles */
            .is-invalid {
                border-color: #dc3545 !important;
                box-shadow: 0 0 0 0.2rem rgba(220, 53, 69, 0.25) !important;
            }

            .is-valid {
                border-color: #28a745 !important;
                box-shadow: 0 0 0 0.2rem rgba(40, 167, 69, 0.25) !important;
            }

            .invalid-feedback {
                display: none;
                color: #dc3545;
                font-size: 0.875rem;
                margin-top: 5px;
                font-weight: 500;
            }

            .valid-feedback {
                display: none;
                color: #28a745;
                font-size: 0.875rem;
                margin-top: 5px;
                font-weight: 500;
            }

            .password-strength {
                margin-top: 5px;
                font-size: 0.875rem;
            }

            .strength-weak { color: #dc3545; }
            .strength-medium { color: #ffc107; }
            .strength-strong { color: #28a745; }

            /* Alert Styling */
            .alert-info {
                background: linear-gradient(45deg, #17a2b8, #138496);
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
                .register-modal {
                    width: 90%;
                    height: auto;
                    min-height: 70vh;
                }
                
                .register-left, .register-right {
                    padding: 40px 30px;
                }
            }

            @media (max-width: 768px) {
                .register-modal {
                    flex-direction: column;
                    width: 95%;
                    margin: 60px auto;
                }
                
                .register-left, .register-right {
                    width: 100%;
                    padding: 40px 30px;
                }
                
                .register-right {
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
                .register-left, .register-right {
                    padding: 30px 20px;
                }
                
                .register-left h3 {
                    font-size: 1.8rem;
                }
                
                .register-right h4 {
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
                    <i class="fas fa-heartbeat"></i>CarePlus+
                </a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse" id="navbarNav">
                    <ul class="navbar-nav ms-auto">
                        <li class="nav-item"><a class="nav-link active" href="index.html">Home</a></li>
                        <li class="nav-item"><a class="nav-link" href="index.html">About</a></li>
                        <li class="nav-item"><a class="nav-link" href="index.html">Services</a></li>
                        <li class="nav-item"><a class="nav-link" href="index.html">Contact</a></li>
                        <li class="nav-item"><a class="nav-link" href="login.jsp">User Login</a></li>
                    </ul>
                </div>
            </div>
        </nav>

        <!-- Enhanced Register Section -->
        <div class="register-modal">
            <!-- Left: Register Form -->
            <div class="register-left">
                <h3><i class="fas fa-user-plus"></i> User Registration</h3>

                <% if (request.getAttribute("msg") != null) { %>
                    <div class="alert alert-info text-center">
                        <i class="fas fa-info-circle me-2"></i><%= request.getAttribute("msg")%>
                    </div>
                <% } %>

                <form id="registerForm" action="./register" method="post" novalidate>
                    <div class="form-group">
                        <label class="form-label">Full Name</label>
                        <input type="text" name="full_name" class="form-control" placeholder="Enter your full name" required>
                        <i class="fas fa-user input-icon"></i>
                        <div class="invalid-feedback">Please enter your full name.</div>
                        <div class="valid-feedback">Looks good!</div>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label">Email Address</label>
                        <input type="email" name="email" class="form-control" placeholder="Enter your email" required pattern="[a-z0-9._%+-]+@[a-z0-9.-]+\.[a-z]{2,}$">
                        <i class="fas fa-envelope input-icon"></i>
                        <div class="invalid-feedback">Please enter a valid email address.</div>
                        <div class="valid-feedback">Valid email format!</div>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label">Password</label>
                        <input type="password" name="pass" id="password" class="form-control" placeholder="Create a strong password" required minlength="8">
                        <i class="fas fa-lock input-icon"></i>
                        <div class="invalid-feedback">Password must be at least 8 characters long.</div>
                        <div class="valid-feedback">Strong password!</div>
                        <div class="password-strength" id="passwordStrength"></div>
                    </div>

                    <div class="form-group">
                        <label class="form-label">Confirm Password</label>
                        <input type="password" name="confirm_password" id="confirmPassword" class="form-control" placeholder="Confirm your password" required>
                        <i class="fas fa-lock input-icon"></i>
                        <div class="invalid-feedback">Passwords do not match.</div>
                        <div class="valid-feedback">Passwords match!</div>
                    </div>
                    
                    <button type="submit" class="btn btn-custom w-100">
                        <i class="fas fa-user-plus me-2"></i>Create Account
                    </button>
                </form>

                <a href="login.jsp">
                    <i class="fas fa-sign-in-alt me-2"></i>Already have an account? Login Here
                </a>
            </div>

            <!-- Right: Info / Benefits -->
            <div class="register-right">
                <div class="register-right-content">
                    <h4>Join CarePlus+ Today</h4>
                    <p>Create your account to access premium healthcare services and manage your medical journey securely.</p>
                    
                    <div class="features-list">
                        <li><i class="fas fa-check-circle"></i> 24/7 Medical Support</li>
                        <li><i class="fas fa-check-circle"></i> Secure Health Records</li>
                        <li><i class="fas fa-check-circle"></i> Instant Doctor Appointments</li>
                        <li><i class="fas fa-check-circle"></i> Medicine Delivery</li>
                        <li><i class="fas fa-check-circle"></i> Lab Test Booking</li>
                        <li><i class="fas fa-check-circle"></i> Emergency Services</li>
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

            // Form Validation
            const form = document.getElementById('registerForm');
            const password = document.getElementById('password');
            const confirmPassword = document.getElementById('confirmPassword');
            const passwordStrength = document.getElementById('passwordStrength');

            // Real-time validation
            form.addEventListener('input', function(e) {
                const target = e.target;
                
                if (target.name === 'email') {
                    validateEmail(target);
                } else if (target.name === 'pass') {
                    validatePassword(target);
                    checkPasswordMatch();
                } else if (target.name === 'confirm_password') {
                    checkPasswordMatch();
                } else if (target.name === 'full_name') {
                    validateName(target);
                }
            });

            // Form submission validation
            form.addEventListener('submit', function(e) {
                e.preventDefault();
                
                if (validateForm()) {
                    // Show loading state
                    const btn = this.querySelector('.btn-custom');
                    const originalText = btn.innerHTML;
                    btn.innerHTML = '<i class="fas fa-spinner fa-spin me-2"></i>Creating Account...';
                    btn.disabled = true;
                    
                    // Submit form after validation
                    setTimeout(() => {
                        this.submit();
                    }, 1500);
                }
            });

            function validateEmail(input) {
                const emailRegex = /^[a-z0-9._%+-]+@[a-z0-9.-]+\.[a-z]{2,}$/i;
                if (emailRegex.test(input.value)) {
                    setValid(input);
                } else {
                    setInvalid(input, 'Please enter a valid email address.');
                }
            }

            function validatePassword(input) {
                const value = input.value;
                
                if (value.length < 8) {
                    setInvalid(input, 'Password must be at least 8 characters long.');
                    updatePasswordStrength('weak');
                } else {
                    // Check password strength
                    let strength = 'weak';
                    if (value.length >= 12) strength = 'strong';
                    else if (value.length >= 8) strength = 'medium';
                    
                    updatePasswordStrength(strength);
                    setValid(input);
                }
            }

            function validateName(input) {
                if (input.value.trim().length >= 2) {
                    setValid(input);
                } else {
                    setInvalid(input, 'Please enter your full name.');
                }
            }

            function checkPasswordMatch() {
                if (password.value && confirmPassword.value) {
                    if (password.value === confirmPassword.value) {
                        setValid(confirmPassword);
                    } else {
                        setInvalid(confirmPassword, 'Passwords do not match.');
                    setInvalid(password, 'Passwords do not match.');
                    updatePasswordStrength('weak');
                    passwordStrength.textContent = 'Passwords do not match';
                    passwordStrength.className = 'password-strength strength-weak';
                    passwordStrength.style.display = 'block';
                    passwordStrength.style.color = '#dc3545';
                }
            }

            function updatePasswordStrength(strength) {
                const messages = {
                    weak: 'Weak password - try adding more characters',
                    medium: 'Medium strength password',
                    strong: 'Strong password!'
                };
                
                passwordStrength.textContent = messages[strength];
                passwordStrength.className = `password-strength strength-${strength}`;
                passwordStrength.style.display = 'block';
            }

            function setValid(input) {
                input.classList.remove('is-invalid');
                input.classList.add('is-valid');
                input.nextElementSibling.style.display = 'none'; // Hide invalid feedback
                const validFeedback = input.parentNode.querySelector('.valid-feedback');
                if (validFeedback) validFeedback.style.display = 'block';
            }

            function setInvalid(input, message) {
                input.classList.remove('is-valid');
                input.classList.add('is-invalid');
                const invalidFeedback = input.parentNode.querySelector('.invalid-feedback');
                if (invalidFeedback) {
                    invalidFeedback.textContent = message;
                    invalidFeedback.style.display = 'block';
                }
                const validFeedback = input.parentNode.querySelector('.valid-feedback');
                if (validFeedback) validFeedback.style.display = 'none';
            }

            function validateForm() {
                let isValid = true;
                const inputs = form.querySelectorAll('input[required]');
                
                inputs.forEach(input => {
                    if (!input.value.trim()) {
                        setInvalid(input, 'This field is required.');
                        isValid = false;
                    }
                });
                
                // Additional validation for email and password
                if (password.value !== confirmPassword.value) {
                    setInvalid(confirmPassword, 'Passwords do not match.');
                    isValid = false;
                }
                
                if (password.value.length < 8) {
                    setInvalid(password, 'Password must be at least 8 characters long.');
                    isValid = false;
                }
                
                return isValid;
            }

            // Initialize tooltips
            const tooltipTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="tooltip"]'));
            const tooltipList = tooltipTriggerList.map(function (tooltipTriggerEl) {
                return new bootstrap.Tooltip(tooltipTriggerEl);
            });
        </script>
    </body>
</html>