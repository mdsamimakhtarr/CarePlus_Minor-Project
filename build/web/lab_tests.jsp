<%@ page import="java.sql.*,com.in.model.User" %>
<%
    User user = (User) session.getAttribute("Session_user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String userName = user.getName();
    String userEmail = user.getEmail();
%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Lab Test Booking - CarePlus+</title>

        <!-- Bootstrap & Icons -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

        <style>
            body {
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                background-color: #f8f9fa;
                color: #333333;
                min-height: 100vh;
                overflow-x: hidden;
            }

            /* Enhanced Navbar */
            .navbar {
                background: #1c1c1c;
                padding: 12px 0;
                border-bottom: 3px solid #00ffd5;
                box-shadow: 0 4px 20px rgba(0, 255, 213, 0.2);
            }

            .navbar-brand {
                color: #00ffd5;
                font-weight: 800;
                font-size: 1.8rem;
                display: flex;
                align-items: center;
            }

            .navbar-brand i {
                margin-right: 10px;
                font-size: 1.8rem;
            }

            .user-info {
                display: flex;
                align-items: center;
                color: white;
                font-weight: 600;
            }

            .btn-logout {
                background: linear-gradient(45deg, #00ffd5, #00695c);
                color: #1c1c1c;
                border: none;
                border-radius: 25px;
                padding: 8px 20px;
                font-weight: 600;
                transition: all 0.3s ease;
                box-shadow: 0 3px 10px rgba(0, 255, 213, 0.3);
            }

            .btn-logout:hover {
                transform: translateY(-2px);
                box-shadow: 0 5px 15px rgba(0, 255, 213, 0.4);
                color: #1c1c1c;
            }

            /* Sidebar Toggle Button */
            #sidebarToggle {
                background: none;
                border: 2px solid #00ffd5;
                color: #00ffd5;
                border-radius: 10px;
                padding: 8px 12px;
                transition: all 0.3s ease;
            }

            #sidebarToggle:hover {
                background: #00ffd5;
                color: #1c1c1c;
                transform: scale(1.05);
            }

            /* Content Wrapper */
            .content-wrapper {
                display: flex;
                min-height: calc(100vh - 56px);
                margin-top: 56px;
            }

            /* Enhanced Sidebar */
            .sidebar {
                width: 280px;
                background: #1c1c1c;
                border-right: 3px solid #00ffd5;
                position: fixed;
                top: 56px;
                left: 0;
                height: calc(100vh - 56px);
                overflow-y: auto;
                transition: all 0.3s ease;
                z-index: 1000;
                box-shadow: 3px 0 15px rgba(0, 0, 0, 0.3);
            }

            .sidebar.hidden {
                transform: translateX(-100%);
            }

            .sidebar-header {
                text-align: center;
                padding: 25px 20px;
                border-bottom: 2px solid rgba(0, 255, 213, 0.3);
                background: rgba(0, 0, 0, 0.2);
            }

            .sidebar-header h5 {
                color: #00ffd5;
                font-weight: 700;
                font-size: 1.4rem;
                margin: 0;
            }

            .sidebar ul {
                list-style: none;
                padding: 0;
                margin: 0;
            }

            .sidebar ul li {
                margin: 8px 15px;
                border-radius: 12px;
                transition: all 0.3s ease;
            }

            .sidebar ul li a {
                color: #ffffff;
                text-decoration: none;
                display: flex;
                align-items: center;
                padding: 15px 20px;
                font-weight: 500;
                border-radius: 12px;
                transition: all 0.3s ease;
                border-left: 3px solid transparent;
            }

            .sidebar ul li a i {
                margin-right: 15px;
                font-size: 1.3rem;
                width: 25px;
                text-align: center;
                color: #00ffd5;
            }

            .sidebar ul li:hover {
                background: rgba(0, 255, 213, 0.1);
                transform: translateX(5px);
            }

            .sidebar ul li.active {
                background: rgba(0, 255, 213, 0.15);
                border-left: 3px solid #00ffd5;
            }

            .sidebar ul li.active a {
                color: #00ffd5;
                font-weight: 600;
            }

            /* Main Content - WHITE BACKGROUND */
            .main-content {
                flex: 1;
                margin-left: 280px;
                padding: 40px;
                transition: margin-left 0.3s ease;
                background-color: #ffffff;
                min-height: calc(100vh - 56px);
            }

            .main-content.full {
                margin-left: 0;
            }

            /* Welcome Section */
            .welcome-section {
                text-align: center;
                margin-bottom: 40px;
                padding: 40px;
                background: linear-gradient(135deg, #ffffff, #f8f9fa);
                border-radius: 20px;
                border: 2px solid #00ffd5;
                box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            }

            .welcome-title {
                color: #1a535c;
                font-weight: 800;
                font-size: 2.5rem;
                margin-bottom: 15px;
            }

            .welcome-subtitle {
                color: #666666;
                font-size: 1.2rem;
                margin-bottom: 0;
            }

            /* Stats Cards */
            .stats-container {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
                gap: 25px;
                margin-bottom: 40px;
            }

            .stat-card {
                background: #ffffff;
                border-radius: 20px;
                padding: 30px;
                border: 2px solid #e0e0e0;
                box-shadow: 0 8px 25px rgba(0, 0, 0, 0.08);
                transition: all 0.3s ease;
                position: relative;
                overflow: hidden;
                text-align: center;
            }

            .stat-card::before {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                right: 0;
                height: 4px;
                background: linear-gradient(45deg, #00ffd5, #00695c);
            }

            .stat-card:hover {
                transform: translateY(-10px);
                box-shadow: 0 15px 35px rgba(0, 255, 213, 0.15);
                border-color: #00ffd5;
            }

            .stat-icon {
                width: 70px;
                height: 70px;
                background: linear-gradient(45deg, #00ffd5, #00695c);
                border-radius: 50%;
                display: flex;
                align-items: center;
                justify-content: center;
                margin: 0 auto 20px;
                color: white;
                font-size: 1.8rem;
                box-shadow: 0 5px 15px rgba(0, 255, 213, 0.3);
            }

            .stat-number {
                font-size: 2.5rem;
                font-weight: 800;
                color: #1a535c;
                margin-bottom: 10px;
            }

            .stat-label {
                color: #666666;
                font-weight: 600;
                font-size: 1.1rem;
            }

            /* Enhanced Test Cards */
            .tests-grid {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
                gap: 25px;
                margin-bottom: 40px;
            }

            .test-card {
                background: linear-gradient(145deg, #ffffff, #f5f5f5);
                border-radius: 20px;
                padding: 30px;
                border: 2px solid #e0e0e0;
                box-shadow: 0 8px 25px rgba(0, 0, 0, 0.08);
                transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
                position: relative;
                overflow: hidden;
                display: flex;
                flex-direction: column;
                height: 100%;
            }

            .test-card::before {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                right: 0;
                height: 4px;
                background: linear-gradient(45deg, #00ffd5, #00695c);
                transform: scaleX(0);
                transform-origin: left;
                transition: transform 0.4s ease;
            }

            .test-card:hover {
                transform: translateY(-12px) scale(1.02);
                box-shadow: 0 20px 40px rgba(0, 255, 213, 0.2);
                border-color: #00ffd5;
            }

            .test-card:hover::before {
                transform: scaleX(1);
            }

            .test-card:hover .test-price {
                transform: scale(1.1);
            }

            .test-header {
                display: flex;
                justify-content: space-between;
                align-items: flex-start;
                margin-bottom: 20px;
            }

            .test-name {
                color: #1a535c;
                font-weight: 700;
                font-size: 1.4rem;
                margin: 0;
                flex: 1;
                padding-right: 15px;
            }

            .test-price {
                background: linear-gradient(45deg, #00ffd5, #00695c);
                color: white;
                padding: 10px 18px;
                border-radius: 20px;
                font-weight: 700;
                font-size: 1.2rem;
                box-shadow: 0 4px 15px rgba(0, 255, 213, 0.3);
                transition: transform 0.3s ease;
                white-space: nowrap;
            }

            .test-description {
                color: #666666;
                margin-bottom: 20px;
                line-height: 1.6;
                flex-grow: 1;
            }

            .test-meta {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 25px;
            }

            .test-category {
                background: #e3f2fd;
                color: #1976d2;
                padding: 6px 12px;
                border-radius: 15px;
                font-size: 0.9rem;
                font-weight: 500;
            }

            .test-duration {
                color: #666666;
                font-size: 0.9rem;
                display: flex;
                align-items: center;
                gap: 5px;
            }

            .test-features {
                margin-bottom: 20px;
                padding: 0;
                list-style: none;
            }

            .test-features li {
                display: flex;
                align-items: center;
                margin-bottom: 8px;
                color: #555;
                font-size: 0.9rem;
            }

            .test-features li i {
                color: #00ffd5;
                margin-right: 8px;
                font-size: 0.8rem;
            }

            .btn-book {
                background: linear-gradient(45deg, #00ffd5, #00695c);
                color: #1c1c1c;
                border: none;
                border-radius: 25px;
                padding: 12px 25px;
                font-weight: 600;
                width: 100%;
                transition: all 0.3s ease;
                box-shadow: 0 4px 15px rgba(0, 255, 213, 0.3);
                position: relative;
                overflow: hidden;
                z-index: 1;
            }

            .btn-book::before {
                content: '';
                position: absolute;
                top: 0;
                left: -100%;
                width: 100%;
                height: 100%;
                background: linear-gradient(45deg, #00695c, #00ffd5);
                transition: all 0.4s ease;
                z-index: -1;
            }

            .btn-book:hover::before {
                left: 0;
            }

            .btn-book:hover {
                transform: translateY(-3px);
                box-shadow: 0 6px 20px rgba(0, 255, 213, 0.4);
                color: #1c1c1c;
            }

            /* Bookings Table */
            .bookings-section {
                background: #ffffff;
                border-radius: 20px;
                padding: 30px;
                border: 2px solid #e0e0e0;
                box-shadow: 0 8px 25px rgba(0, 0, 0, 0.08);
                margin-bottom: 40px;
            }

            .section-header {
                color: #1a535c;
                font-weight: 700;
                margin-bottom: 25px;
                display: flex;
                align-items: center;
                gap: 12px;
                font-size: 1.5rem;
            }

            .section-header i {
                color: #00ffd5;
            }

            .table-container {
                overflow-x: auto;
                border-radius: 15px;
            }

            .custom-table {
                width: 100%;
                border-collapse: collapse;
                margin: 0;
            }

            .custom-table thead {
                background: linear-gradient(45deg, #00ffd5, #00695c);
            }

            .custom-table th {
                color: white;
                font-weight: 600;
                padding: 15px 12px;
                text-align: center;
                border: none;
            }

            .custom-table td {
                padding: 15px 12px;
                text-align: center;
                vertical-align: middle;
                border-bottom: 1px solid #e0e0e0;
                background: white;
            }

            .custom-table tbody tr {
                transition: all 0.3s ease;
            }

            .custom-table tbody tr:hover {
                background-color: #f8f9fa;
                transform: scale(1.01);
            }

            /* Status Badges */
            .status-badge {
                padding: 8px 16px;
                border-radius: 20px;
                font-weight: 600;
                font-size: 0.85rem;
            }

            .status-pending {
                background: #fff3cd;
                color: #856404;
                border: 1px solid #ffeaa7;
            }

            .status-approved {
                background: #d1ecf1;
                color: #0c5460;
                border: 1px solid #bee5eb;
            }

            .status-completed {
                background: #d4edda;
                color: #155724;
                border: 1px solid #c3e6cb;
            }

            .status-rejected {
                background: #f8d7da;
                color: #721c24;
                border: 1px solid #f5c6cb;
            }

            .btn-report {
                background: linear-gradient(45deg, #0984e3, #0770c4);
                color: white;
                border: none;
                border-radius: 20px;
                padding: 8px 16px;
                font-weight: 500;
                font-size: 0.85rem;
                transition: all 0.3s ease;
                text-decoration: none;
                display: inline-block;
            }

            .btn-report:hover {
                transform: translateY(-2px);
                box-shadow: 0 4px 15px rgba(9, 132, 227, 0.3);
                color: white;
            }

            .btn-report:disabled {
                background: #6c757d;
                cursor: not-allowed;
                transform: none;
                box-shadow: none;
            }

            /* Footer */
            footer {
                background: #1c1c1c;
                color: #ffffff;
                padding: 40px 20px;
                text-align: center;
                border-top: 3px solid #00ffd5;
                margin-top: 60px;
            }

            footer a {
                color: #00ffd5;
                text-decoration: none;
                margin: 0 10px;
                transition: all 0.3s ease;
            }

            footer a:hover {
                color: #ffffff;
                text-decoration: underline;
            }

            /* Scrollbar Styling */
            .sidebar::-webkit-scrollbar {
                width: 6px;
            }

            .sidebar::-webkit-scrollbar-track {
                background: rgba(255, 255, 255, 0.1);
                border-radius: 3px;
            }

            .sidebar::-webkit-scrollbar-thumb {
                background: #00ffd5;
                border-radius: 3px;
            }

            .sidebar::-webkit-scrollbar-thumb:hover {
                background: #00e6c0;
            }

            /* Responsive Design */
            @media (max-width: 768px) {
                .sidebar {
                    width: 250px;
                }

                .main-content {
                    margin-left: 0;
                    padding: 20px;
                }

                .tests-grid {
                    grid-template-columns: 1fr;
                }

                .stats-container {
                    grid-template-columns: 1fr;
                }

                .welcome-title {
                    font-size: 2rem;
                }

                .welcome-section {
                    padding: 30px 20px;
                }

                .test-header {
                    flex-direction: column;
                    gap: 15px;
                }
            }
        </style>
    </head>
    <body>

        <!-- Navbar -->
        <nav class="navbar navbar-expand-lg navbar-dark fixed-top">
            <div class="container-fluid">
                <button class="btn" id="sidebarToggle">
                    <i class="fas fa-bars"></i>
                </button>
                <a class="navbar-brand" href="#">
                    <i class="fas fa-heartbeat"></i>CarePlus+
                </a>
                <div class="ms-auto user-info">
                    <i class="fas fa-user-circle me-2"></i>
                    <span class="me-3"><%= userName%></span>
                    <form action="./logout" method="post" style="display:inline;">
                        <button type="submit" class="btn btn-logout">
                            <i class="fas fa-sign-out-alt me-1"></i> Logout
                        </button>
                    </form>
                </div>
            </div>
        </nav>

        <!-- Content Wrapper -->
        <div class="content-wrapper">

            <!-- Sidebar -->
            <div class="sidebar" id="sidebar">
                <div class="sidebar-header">
                    <h5><i class="fas fa-medkit me-2"></i>Our Services</h5>
                </div>
                <ul>
                    <li><a href="Profile.jsp"><i class="fas fa-user-circle"></i> Profile</a></li>
                    <li><a href="UploadPrecription.jsp"><i class="fas fa-file-medical"></i> Upload Prescription</a></li>
                    <li><a href="viewPrescriptions.jsp"><i class="fas fa-file-medical-alt"></i> My Prescription</a></li>
                    <li><a href="ViewDoctors.jsp"><i class="fas fa-user-md"></i> View Doctors</a></li>
                    <li><a href="bookAppointment.jsp"><i class="fas fa-calendar-check"></i> Book Appointment</a></li>
                    <li><a href="myAppointments.jsp"><i class="fas fa-calendar-alt"></i> My Appointments</a></li>
                    <li><a href="medicine_list.jsp"><i class="fas fa-pills"></i> Order Medicine</a></li>
                    <li><a href="emergency.jsp"><i class="fas fa-ambulance"></i> Emergency Request</a></li>
                    <li class="active"><a href="lab_tests.jsp"><i class="fas fa-flask"></i> Lab Test</a></li>
                    <li><a href="BloodRequest.jsp"><i class="fas fa-tint"></i> Blood Request</a></li>
                    <li><a href="settings.jsp"><i class="fas fa-cog"></i> Change Password</a></li>
                    <li><a href="Feedback.jsp"><i class="fas fa-comment-dots"></i> Feedback</a></li>
                    <li><a href="FAQ.jsp"><i class="fas fa-question-circle"></i> FAQ</a></li>
                    <li><a href="About.jsp"><i class="fas fa-info-circle"></i> About</a></li>
                    <li><a href="Contact.jsp"><i class="fas fa-phone"></i> Contact Us</a></li>
                </ul>
            </div>

            <!-- Main Content -->
            <div class="main-content" id="mainContent">
                <!-- Welcome Section -->
                <div class="welcome-section">
                    <h1 class="welcome-title"><i class="fas fa-flask"></i> Laboratory Test Booking</h1>
                    <p class="welcome-subtitle">Book diagnostic tests with confidence and track your reports in real-time</p>
                </div>

                <!-- Stats Section -->
                <div class="stats-container">
                    <div class="stat-card">
                        <div class="stat-icon">
                            <i class="fas fa-vial"></i>
                        </div>
                        <div class="stat-number">
                            <%
                                try {
                                    Class.forName("com.mysql.cj.jdbc.Driver");
                                    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/careplus", "root", "Samim");
                                    PreparedStatement ps = con.prepareStatement("SELECT COUNT(*) as total FROM lab_tests WHERE is_active = TRUE");
                                    ResultSet rs = ps.executeQuery();
                                    if (rs.next()) {
                                        out.print(rs.getInt("total"));
                                    }
                                    con.close();
                                } catch (Exception e) {
                                    out.print("0");
                                }
                            %>
                        </div>
                        <div class="stat-label">Available Tests</div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-icon">
                            <i class="fas fa-calendar-check"></i>
                        </div>
                        <div class="stat-number">
                            <%
                                try {
                                    Class.forName("com.mysql.cj.jdbc.Driver");
                                    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/careplus", "root", "Samim");
                                    PreparedStatement ps = con.prepareStatement("SELECT COUNT(*) as total FROM lab_bookings WHERE user_email=?");
                                    ps.setString(1, userEmail);
                                    ResultSet rs = ps.executeQuery();
                                    if (rs.next()) {
                                        out.print(rs.getInt("total"));
                                    }
                                    con.close();
                                } catch (Exception e) {
                                    out.print("0");
                                }
                            %>
                        </div>
                        <div class="stat-label">Your Bookings</div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-icon">
                            <i class="fas fa-file-medical"></i>
                        </div>
                        <div class="stat-number">
                            <%
                                try {
                                    Class.forName("com.mysql.cj.jdbc.Driver");
                                    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/careplus", "root", "Samim");
                                    PreparedStatement ps = con.prepareStatement("SELECT COUNT(*) as total FROM lab_bookings WHERE user_email=? AND report_file IS NOT NULL");
                                    ps.setString(1, userEmail);
                                    ResultSet rs = ps.executeQuery();
                                    if (rs.next()) {
                                        out.print(rs.getInt("total"));
                                    }
                                    con.close();
                                } catch (Exception e) {
                                    out.print("0");
                                }
                            %>
                        </div>
                        <div class="stat-label">Reports Ready</div>
                    </div>
                </div>

                <!-- Available Tests Section -->
                <div class="bookings-section">
                    <h3 class="section-header">
                        <i class="fas fa-list-alt"></i> Available Laboratory Tests
                    </h3>
                    <div class="tests-grid">
                        <%
                            try {
                                Class.forName("com.mysql.cj.jdbc.Driver");
                                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/careplus", "root", "Samim");
                                PreparedStatement ps = con.prepareStatement("SELECT * FROM lab_tests WHERE is_active = TRUE ORDER BY category, test_name");
                                ResultSet rs = ps.executeQuery();
                                while (rs.next()) {
                        %>
                        <div class="test-card">
                            <div class="test-header">
                                <h4 class="test-name"><%= rs.getString("test_name")%></h4>
                                <div class="test-price">?<%= rs.getDouble("price")%></div>
                            </div>
                            <p class="test-description"><%= rs.getString("description")%></p>

                            <!-- Enhanced Test Features -->
                            <ul class="test-features">
                                <li><i class="fas fa-check-circle"></i> Accurate Results</li>
                                <li><i class="fas fa-check-circle"></i> Certified Labs</li>
                                <li><i class="fas fa-check-circle"></i> Home Collection Available</li>
                            </ul>

                            <div class="test-meta">
                                <span class="test-category"><%= rs.getString("category")%></span>
                                <span class="test-duration">
                                    <i class="far fa-clock"></i> <%= rs.getString("duration")%>
                                </span>
                            </div>
                            <form action="BookLabTestServlet" method="post">
                                <input type="hidden" name="test_id" value="<%= rs.getInt("id")%>">
                                <button type="submit" class="btn btn-book">Book This Test</button>
                            </form>

                        </div>
                        <%
                            }
                            con.close();
                        } catch (Exception e) {
                        %>
                        <div class="test-card">
                            <div class="test-header">
                                <h4 class="test-name">Error Loading Tests</h4>
                            </div>
                            <p class="test-description">Unable to load available tests. Please try again later.</p>
                        </div>
                        <% } %>
                    </div>
                </div>

                <!-- Your Bookings Section -->
                <div class="bookings-section">
                    <h3 class="section-header">
                        <i class="fas fa-history"></i> Your Test Bookings
                    </h3>
                    <div class="table-container">
                        <table class="custom-table">
                            <thead>
                                <tr>
                                    <th>Booking ID</th>
                                    <th>Test Name</th>
                                    <th>Status</th>
                                    <th>Booking Date</th>
                                    <th>Report</th>
                                </tr>
                            </thead>
                            <tbody>
                                <%
                                    try {
                                        Class.forName("com.mysql.cj.jdbc.Driver");
                                        Connection con2 = DriverManager.getConnection("jdbc:mysql://localhost:3306/careplus", "root", "Samim");
                                        String query = "SELECT b.id, t.test_name, b.status, b.booking_date, b.report_file FROM lab_bookings b JOIN lab_tests t ON b.test_id = t.id WHERE b.user_email=? ORDER BY b.booking_date DESC";
                                        PreparedStatement ps2 = con2.prepareStatement(query);
                                        ps2.setString(1, userEmail);
                                        ResultSet rs2 = ps2.executeQuery();
                                        boolean hasBookings = false;
                                        while (rs2.next()) {
                                            hasBookings = true;
                                            String status = rs2.getString("status");
                                            String statusClass = "status-" + status.toLowerCase();
                                %>
                                <tr>
                                    <td><strong>#<%= rs2.getInt("id")%></strong></td>
                                    <td><%= rs2.getString("test_name")%></td>
                                    <td>
                                        <span class="status-badge <%= statusClass%>">
                                            <i class="fas 
                                               <%= status.equalsIgnoreCase("pending") ? "fa-clock"
                                                       : status.equalsIgnoreCase("approved") ? "fa-check"
                                                               : status.equalsIgnoreCase("completed") ? "fa-file-medical" : "fa-times"%>">
                                            </i>
                                            <%= status%>
                                        </span>
                                    </td>
                                    <td>
                                        <small><%= rs2.getTimestamp("booking_date")%></small>
                                    </td>
                                    <td>
                                        <% if (rs2.getString("report_file") != null) {%>
                                        <a href="reports/<%= rs2.getString("report_file")%>" target="_blank" class="btn-report">
                                            <i class="fas fa-download"></i> Download
                                        </a>
                                        <% } else { %>
                                        <span class="text-muted">Not Available</span>
                                        <% } %>
                                    </td>
                                </tr>
                                <%
                                    }
                                    if (!hasBookings) {
                                %>
                                <tr>
                                    <td colspan="5" class="text-center text-muted">
                                        <i class="fas fa-info-circle"></i> No test bookings found. Book your first test above!
                                    </td>
                                </tr>
                                <%
                                    }
                                    con2.close();
                                } catch (Exception e) {
                                %>
                                <tr>
                                    <td colspan="5" class="text-center text-danger">
                                        <i class="fas fa-exclamation-triangle"></i> Error loading bookings: <%= e.getMessage()%>
                                    </td>
                                </tr>
                                <% }%>
                            </tbody>
                        </table>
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
                    const sidebarToggle = document.getElementById('sidebarToggle');
                    const sidebar = document.getElementById('sidebar');
                    const mainContent = document.getElementById('mainContent');
                    // Sidebar Toggle
                    sidebarToggle.addEventListener('click', function() {
                    sidebar.classList.toggle('hidden');
                            mainContent.classList.toggle('full');
                    });
                    // Add loading animation to book buttons
                    document.querySelectorAll('.btn-book').forEach(button = > {
            button.addEventListener('click', function() {
            const originalText = this.innerHTML;
                    this.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Booking...';
                    this.disabled = true;
                    // Revert after 3 seconds if still on page
                    setTimeout(() = > {
                    this.innerHTML = originalText;
                            this.disabled = false;
                    }, 3000);
            });
            });
                    // Add hover effects to table rows
                    const tableRows = document.querySelectorAll('.custom-table tbody tr');
                    tableRows.forEach(row = > {
                    row.addEventListener('mouseenter', function() {
                    this.style.transform = 'scale(1.01)';
                    });
                            row.addEventListener('mouseleave', function() {
                            this.style.transform = 'scale(1)';
                            });
                    });
                    // Enhanced card animations
                    const testCards = document.querySelectorAll('.test-card');
                    testCards.forEach(card = > {
                    card.addEventListener('mouseenter', function() {
                    this.style.zIndex = '10';
                    });
                            card.addEventListener('mouseleave', function() {
                            this.style.zIndex = '1';
                            });
                    });
        </script>
    </body>
</html>