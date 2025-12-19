<%@ page import="javax.servlet.http.*, java.sql.*" %>
<%
    // Ensure session exists
    if (session == null || session.getAttribute("adminName") == null) {
        response.sendRedirect("AdminLogin.jsp");
        return;
    }

    String adminName = (String) session.getAttribute("adminName");
    String adminEmail = (String) session.getAttribute("adminEmail");
%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Admin Dashboard - CarePlus+</title>

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">

        <style>
            body {
                font-family: Arial, sans-serif;
                margin: 0;
                background: #f4f4f4;
                min-height: 100vh;
            }

            /* Navbar */
            .navbar { 
                background: #1c1c1c; 
                color: #fff; 
                padding: 12px 0;
            }
            .navbar-brand { 
                color: #00ffd5 !important; 
                font-weight: bold; 
                font-size: 1.6rem;
                display: flex;
                align-items: center;
            }
            .navbar-brand i {
                margin-right: 10px;
                font-size: 1.8rem;
            }
            .admin-info {
                display: flex;
                align-items: center;
                background: rgba(0,255,213,0.1);
                padding: 8px 15px;
                border-radius: 25px;
                border: 1px solid rgba(0,255,213,0.3);
            }
            .btn-logout {
                background: linear-gradient(90deg, #00ffd5, #00695c);
                color: #1c1c1c; 
                border: none; 
                border-radius: 25px; 
                padding: 8px 20px;
                font-weight: 600; 
                transition: all 0.3s ease;
                display: flex;
                align-items: center;
                gap: 8px;
            }
            .btn-logout:hover { 
                transform: scale(1.05); 
                color: #fff; 
                box-shadow: 0 5px 15px rgba(0,255,213,0.4);
            }

            /* Sidebar */
            .sidebar {
                width: 250px; 
                background: #1c1c1c; 
                position: fixed; 
                top: 0; 
                bottom: 0;
                padding-top: 100px; 
                overflow-y: auto;
                box-shadow: 5px 0 15px rgba(0,0,0,0.2);
                z-index: 100;
            }
            .sidebar h5 { 
                text-align:center; 
                padding:15px; 
                color:#00ffd5; 
                border-bottom:1px solid rgba(0,255,213,0.2); 
                font-weight: 600;
                margin-bottom: 20px;
            }
            .sidebar ul { 
                list-style:none; 
                padding:0; 
                margin: 0;
            }
            .sidebar ul li { 
                padding:12px 20px; 
                border-bottom:1px solid rgba(0,255,213,0.1); 
                transition: all 0.3s ease;
            }
            .sidebar ul li a { 
                color:#fff; 
                text-decoration:none; 
                display:flex; 
                align-items: center;
                font-weight:500; 
            }
            .sidebar ul li a i { 
                margin-right:12px; 
                color:#00ffd5; 
                font-size: 1.2rem;
                width: 24px;
                text-align: center;
            }
            .sidebar ul li:hover { 
                background: rgba(0,255,213,0.15); 
                border-radius:8px; 
                transform: translateX(5px);
            }
            .sidebar ul li.active { 
                background: rgba(0,255,213,0.2); 
                border-radius:8px; 
                border-left: 4px solid #00ffd5;
            }

            /* Main Content */
            .main-content { 
                margin-left:250px; 
                padding: 40px;
                min-height: calc(100vh - 120px);
                background: white;
                color: #333;
            }
            .welcome-section {
                background: #f8f9fa;
                border-radius: 15px;
                padding: 30px;
                margin-bottom: 30px;
                box-shadow: 0 5px 15px rgba(0,0,0,0.1);
                border-left: 5px solid #00ffd5;
            }
            .main-content h2 { 
                color:#00ffd5; 
                font-weight:bold; 
                margin-bottom:10px; 
                font-size: 2.2rem;
            }
            .main-content p { 
                font-size:1.1rem; 
                margin-bottom:0; 
                color: #666;
            }

            /* Dashboard cards */
            .dashboard-cards { 
                display:grid; 
                grid-template-columns:repeat(auto-fill,minmax(280px,1fr)); 
                gap:25px; 
                margin-top:30px; 
            }
            .card { 
                border-radius:15px; 
                padding:30px 25px; 
                text-align:center; 
                background: white;
                color:#333; 
                box-shadow:0 10px 20px rgba(0,0,0,0.1); 
                transition:all 0.3s ease;
                border: 1px solid #e9ecef;
                position: relative;
                overflow: hidden;
            }
            .card::before {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                right: 0;
                height: 4px;
                background: linear-gradient(90deg, #00ffd5, #2f74c0);
            }
            .card i { 
                font-size:2.8rem; 
                margin-bottom:20px; 
                color:#00ffd5; 
                background: rgba(0,255,213,0.1);
                width: 80px;
                height: 80px;
                display: flex;
                align-items: center;
                justify-content: center;
                border-radius: 50%;
                margin: 0 auto 20px;
            }
            .card h5 {
                font-weight: 600;
                margin-bottom: 15px;
                font-size: 1.3rem;
                color: #333;
            }
            .card p {
                color: #666;
                font-size: 0.95rem;
                line-height: 1.5;
            }
            .card:hover { 
                transform:translateY(-10px); 
                box-shadow:0 15px 30px rgba(0,0,0,0.2);
                border-color: rgba(0,255,213,0.3);
            }

            /* Stats Section */
            .stats-container {
                display: grid;
                grid-template-columns: repeat(auto-fill, minmax(200px, 1fr));
                gap: 20px;
                margin-top: 40px;
            }
            .stat-card {
                background: white;
                border-radius: 15px;
                padding: 20px;
                text-align: center;
                border: 1px solid #e9ecef;
                box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            }
            .stat-number {
                font-size: 2.2rem;
                font-weight: 700;
                color: #00ffd5;
                margin-bottom: 5px;
            }
            .stat-label {
                font-size: 0.9rem;
                color: #666;
            }

            /* Footer */
            footer { 
                background:#1c1c1c; 
                color:white; 
                padding:30px 20px; 
                text-align:center; 
                margin-top: 40px;
            }
            footer a { 
                color:#00ffd5; 
                text-decoration:none; 
                margin:0 10px; 
                transition: all 0.3s;
            }
            footer a:hover { 
                text-decoration:underline; 
                color: #00e6c3;
            }

            /* Responsive */
            @media (max-width: 992px) {
                .sidebar {
                    width: 220px;
                }
                .main-content {
                    margin-left: 220px;
                }
            }

            @media (max-width: 768px) {
                .sidebar {
                    width: 100%;
                    position: relative;
                    padding-top: 20px;
                    height: auto;
                }
                .main-content {
                    margin-left: 0;
                }
                .dashboard-cards {
                    grid-template-columns: 1fr;
                }
            }
        </style>
    </head>
    <body>

        <!-- Navbar -->
        <nav class="navbar navbar-expand-lg navbar-dark fixed-top">
            <div class="container-fluid">
                <a class="navbar-brand" href="#">
                    <i class="bi bi-heart-pulse"></i>CarePlus+ Admin
                </a>
                <div class="ms-auto d-flex align-items-center">
                    <div class="admin-info me-3">
                        <i class="bi bi-person-circle text-white me-2"></i>
                        <span class="text-white"><%= adminName%></span>
                    </div>
                    <form action="AdminLogout" method="post" style="display:inline;">
                        <button type="submit" class="btn btn-logout">
                            <i class="bi bi-box-arrow-right"></i> Logout
                        </button>
                    </form>
                </div>
            </div>
        </nav>

        <!-- Sidebar -->
        <div class="sidebar">
            <h5><i class="bi bi-speedometer2 me-2"></i>Admin Panel</h5>
            <ul>
                <li class="active"><a href="admin_dashboard.jsp"><i class="bi bi-house-fill"></i> Admin Dashboard</a></li>
                <li><a href="adminAppointments.jsp"><i class="bi bi-calendar-check-fill"></i> Appointments</a></li>
                <li><a href="admin_queries.jsp"><i class="bi bi-question-circle"></i> User Queries</a></li>
                <li><a href="admin_orders.jsp"><i class="bi bi-bag-plus"></i> Medicine Requests</a></li>
                <li><a href="admin_lab.jsp"><i class="bi bi-capsule"></i> Lab Tests</a></li>
                <li><a href="BloodRequest.jsp"><i class="fas fa-droplet"></i> Blood Request</a></li>
                <li><a href="EmergencyRequest.jsp"><i class="bi bi-activity"></i> Emergency Requests</a></li>
                <li><a href="Settings.jsp"><i class="bi bi-gear-fill"></i> Change Password</a></li>
            </ul>
        </div>

        <!-- Main Content -->
        <div class="main-content">
            <div class="welcome-section">
                <br>
                <h2>Welcome, <%= adminName%>!</h2>
                <p>This is your admin dashboard. Use the sidebar to navigate through the panel and manage the platform efficiently.</p>
            </div>

            <!-- Stats Section -->
            <div class="stats-container">
                <div class="stat-card">
                    <div class="stat-number">1,248</div>
                    <div class="stat-label">Total Users</div>
                </div>
                <div class="stat-card">
                    <div class="stat-number">356</div>
                    <div class="stat-label">Appointments Today</div>
                </div>
                <div class="stat-card">
                    <div class="stat-number">42</div>
                    <div class="stat-label">Pending Requests</div>
                </div>
                <div class="stat-card">
                    <div class="stat-number">98%</div>
                    <div class="stat-label">System Uptime</div>
                </div>
            </div>

            <!-- Dashboard Cards -->
            <div class="dashboard-cards">
                <div class="card">
                    <i class="bi bi-people-fill"></i>
                    <h5>Manage Users</h5>
                    <p>View and manage all registered users, their profiles and activities.</p>
                </div>
                <div class="card">
                    <i class="bi bi-calendar-check-fill"></i>
                    <h5>Appointments</h5>
                    <p>Check and manage doctor appointments, schedules and availability.</p>
                </div>
                <div class="card">
                    <i class="bi bi-journal-medical"></i>
                    <h5>Doctors</h5>
                    <p>Manage doctor profiles, specialties, schedules and approvals.</p>
                </div>
                <div class="card">
                    <i class="bi bi-bar-chart-line-fill"></i>
                    <h5>Analytics</h5>
                    <p>View platform statistics, reports and performance metrics.</p>
                </div>
                <div class="card">
                    <i class="bi bi-chat-dots"></i>
                    <h5>User Queries</h5>
                    <p>Respond to user inquiries, feedback and support requests.</p>
                </div>
                <div class="card">
                    <i class="bi bi-shield-check"></i>
                    <h5>System Health</h5>
                    <p>Monitor system performance, logs and security status.</p>
                </div>
            </div>
        </div>

        <!-- Footer -->
        <footer>
            <p>© 2025 CarePlus+. All Rights Reserved.</p>
            <p>
                <a href="#"><i class="bi bi-facebook"></i> Facebook</a> | 
                <a href="#"><i class="bi bi-instagram"></i> Instagram</a> | 
                <a href="#"><i class="bi bi-twitter"></i> Twitter</a> | 
                <a href="#"><i class="bi bi-linkedin"></i> LinkedIn</a>
            </p>
        </footer>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
        <script>
                    // Add active class to current page in sidebar
                    document.addEventListener('DOMContentLoaded', function() {
                    const currentPage = window.location.pathname.split('/').pop();
                            const menuItems = document.querySelectorAll('.sidebar ul li a');
                            menuItems.forEach(item = > {
                            if (item.getAttribute('href') === currentPage) {
                            item.parentElement.classList.add('active');
                            }
                            });
                    });
        </script>
    </body>
</html>