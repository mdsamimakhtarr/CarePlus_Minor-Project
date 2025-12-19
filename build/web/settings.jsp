<%@ page import="javax.servlet.http.HttpSession" %>
<%@ page import="com.in.model.User" %>
<%
    // ? Use built-in session, do not change logic
    if (session == null || session.getAttribute("Session_user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    User user = (User) session.getAttribute("Session_user");
%>

<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Settings - CarePlus+</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">

        <style>
            body {
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                min-height: 100vh;
                display: flex;
                flex-direction: column;
                background: linear-gradient(135deg, #0f2027, #203a43, #2c5364);
                color: #fff;
                margin:0; padding:0;
            }

            /* Navbar */
            .navbar {
                position: sticky;
                top: 0;
                z-index: 1000;
                background: rgba(0,0,0,0.7);
                transition: background 0.5s ease, opacity 0.5s ease;
            }
            .navbar.scrolled {
                background: rgba(0,0,0,0.9);
                opacity: 0.95;
            }
            .navbar-brand {
                font-weight: bold;
                font-size: 1.6rem;
                color: #00ffd5 !important;
            }
            .nav-link {
                color: #fff !important;
                margin: 0 10px;
                transition: color 0.3s;
            }
            .nav-link:hover { color: #00ffd5 !important; }

            /* Main Container */
            .main-container {
                flex: 1;
                display: flex;
                flex-direction: column;
                align-items: center;
                justify-content: center;
                padding: 20px;
                margin-top: 20px;
            }

            /* Settings Card */
            .settings-card {
                width: 100%;
                max-width: 900px;
                border-radius: 20px;
                overflow: hidden;
                box-shadow: 0 15px 50px rgba(0,0,0,0.8);
                background: #1c1c1c;
                margin-bottom: 30px;
            }

            .settings-header {
                background: #2c2c2c;
                padding: 20px;
                text-align: center;
                border-bottom: 2px solid #00ffd5;
            }

            .settings-header h3 {
                color: #00ffd5;
                margin: 0;
                font-weight: 600;
            }

            .settings-header h3 i {
                color: yellow;
                margin-right: 8px;
                font-size: 35px;
            }

            .settings-body {
                display: flex;
                flex-wrap: wrap;
                padding: 0;
            }

            .settings-left, .settings-right {
                padding: 40px 30px;
                display: flex;
                flex-direction: column;
                justify-content: center;
            }

            .settings-left {
                flex: 1;
                min-width: 300px;
                background: #2c2c2c;
                color: #fff;
            }

            .settings-right {
                flex: 1;
                min-width: 300px;
                background: #2f74c0;
                color: #fff;
                text-align: center;
                justify-content: center;
                align-items: center;
            }

            .settings-left .form-control {
                margin-bottom: 15px;
                border-radius: 10px;
                border: 1px solid #00ffd5;
                background-color: #1c1c1c;
                color: #fff;
                padding: 10px 15px;
            }

            .settings-left .form-control::placeholder { color: #ccc; }

            .settings-left .btn-custom {
                background-color: #00ffd5;
                color: #1c1c1c;
                border-radius: 12px;
                font-weight: 600;
                transition: transform 0.2s;
                margin-top: 10px;
                padding: 10px;
            }

            .settings-left .btn-custom:hover {
                background-color: #00e6c3;
                transform: translateY(-2px);
            }

            .settings-left a {
                color: #00ffd5;
                text-decoration: none;
                text-align: center;
                display: block;
                margin-top: 15px;
            }

            .settings-left a:hover { color: #00e6c3; }

            .settings-right h4 {
                margin-bottom: 20px;
                font-weight: 600;
            }

            .settings-right p {
                font-size: 1rem;
                line-height: 1.6;
            }

            /* Footer */
            footer {
                background: #0f2027;
                color: white;
                padding: 40px 20px;
                text-align: center;
                margin-top: auto;
            }

            footer a { color: #00ffd5; text-decoration: none; margin: 0 8px; }
            footer a:hover { text-decoration: underline; color: #00e6c3; }

            /* Responsive */
            @media(max-width: 768px) {
                .settings-body {
                    flex-direction: column;
                }
                .settings-left, .settings-right {
                    width: 100%;
                }
            }
        </style>
    </head>
    <body>

        <!-- Navbar -->
        <nav id="navbar" class="navbar navbar-expand-lg navbar-dark">
            <div class="container-fluid">
                <a class="navbar-brand" href="#">CarePlus+</a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse" id="navbarNav">
                    <ul class="navbar-nav ms-auto">
                        <li class="nav-item"><a class="nav-link" href="Profile.jsp">Profile</a></li>
                        <li class="nav-item"><a class="nav-link active" href="settings.jsp">Settings</a></li>
                    </ul>
                </div>
            </div>
        </nav>

        <!-- Main Content -->
        <div class="main-container">
            <!-- Settings Card -->
            <div class="settings-card">
                <div class="settings-header">
                    <h3><i class="bi bi-gear-fill"></i> Account Settings</h3>
                </div>
                <div class="settings-body">
                    <!-- Left: Settings Form -->
                    <div class="settings-left">
                        <% String msg = (String) request.getAttribute("msg");
                        if (msg != null) {%>
                        <div class="alert alert-info text-center"><%= msg%></div>
                        <% }%>

                        <form action="./UpdatePasswordServlet" method="post">
                            <div class="mb-3">
                                <label for="email" class="form-label">Email:</label>
                                <input type="email" class="form-control" id="email" value="<%= user.getEmail()%>" readonly>
                            </div>
                            <div class="mb-3">
                                <label for="currentPassword" class="form-label">Current Password:</label>
                                <input type="password" name="currentPassword" class="form-control" id="currentPassword" placeholder="Enter Current Password" required>
                            </div>
                            <div class="mb-3">
                                <label for="newPassword" class="form-label">New Password:</label>
                                <input type="password" name="newPassword" class="form-control" id="newPassword" placeholder="Enter New Password" required>
                            </div>
                            <div class="mb-3">
                                <label for="confirmPassword" class="form-label">Confirm Password:</label>
                                <input type="password" name="confirmPassword" class="form-control" id="confirmPassword" placeholder="Confirm New Password" required>
                            </div>
                            <button type="submit" class="btn btn-custom w-100">Update Password</button>
                        </form>
                        <a href="Profile.jsp">? Back to Profile</a>
                    </div>

                    <!-- Right: Info Panel -->
                    <div class="settings-right">
                        <h4>Manage Your Account</h4>
                        <p>Keep your account secure by updating your password regularly.<br>We care for your privacy & safety at <b>CarePlus+</b>.</p>
                        <div class="mt-4">
                            <i class="bi bi-shield-check" style="font-size: 4rem;"></i>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Footer -->
        <footer>
            <p>© 2025 CarePlus+. All Rights Reserved.</p>
            <p>
                <a href="#">Facebook</a> | 
                <a href="#">Instagram</a> | 
                <a href="#">Twitter</a> | 
                <a href="#">LinkedIn</a>
            </p>
        </footer>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
        <script>
            // Navbar fade on scroll
            const navbar = document.getElementById("navbar");
            window.addEventListener("scroll", () => {
                if (window.scrollY > 50) navbar.classList.add("scrolled");
                else navbar.classList.remove("scrolled");
            });
        </script>

    </body>
</html>