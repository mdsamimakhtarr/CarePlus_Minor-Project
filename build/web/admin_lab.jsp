<%@ page import="java.sql.*" %>
<%@ page import="javax.servlet.http.HttpSession" %>

<%
    // Session check
    if (session == null || session.getAttribute("adminName") == null) {
        response.sendRedirect("AdminLogin.jsp");
        return;
    }

    String adminName = (String) session.getAttribute("adminName");
%>

<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Admin - Lab Test Management | CarePlus+</title>

        <!-- Bootstrap & Icons -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

        <style>
            body {
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                background-color: #f8f9fa;
                color: #333333;
                overflow-x: hidden;
            }

            /* Enhanced Navbar */
            .navbar {
                background: #1c1c1c !important;
                padding: 12px 0;
                transition: all 0.3s ease;
                box-shadow: 0 2px 15px rgba(0, 0, 0, 0.3);
                border-bottom: 3px solid #00ffd5;
            }

            .navbar-brand {
                color: #00ffd5 !important;
                font-weight: 800;
                font-size: 1.8rem;
                display: flex;
                align-items: center;
            }

            .navbar-brand i {
                color: #00ffd5;
                margin-right: 10px;
                font-size: 1.8rem;
            }

            .admin-info {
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

            /* Toggle Button */
            #toggleSidebar {
                background: none;
                border: none;
                color: #00ffd5;
                font-size: 1.8rem;
                margin-right: 15px;
                cursor: pointer;
                transition: all 0.3s ease;
            }

            #toggleSidebar:hover {
                color: #ffffff;
                transform: scale(1.1);
            }

            /* Enhanced Sidebar */
            .sidebar {
                width: 260px;
                background: #1c1c1c;
                position: fixed;
                top: 0;
                bottom: 0;
                left: 0;
                padding-top: 90px;
                overflow-y: auto;
                transition: all 0.3s ease;
                box-shadow: 3px 0 15px rgba(0, 0, 0, 0.3);
                z-index: 1000;
                border-right: 2px solid #00ffd5;
            }

            .sidebar-header {
                text-align: center;
                padding: 20px 15px;
                border-bottom: 1px solid rgba(0, 255, 213, 0.2);
                margin-bottom: 10px;
            }

            .sidebar-header h5 {
                color: #00ffd5;
                font-weight: 700;
                font-size: 1.3rem;
                margin: 0;
            }

            .sidebar ul {
                list-style: none;
                padding: 0;
                margin: 0;
            }

            .sidebar ul li {
                margin: 8px 15px;
                border-radius: 10px;
                transition: all 0.3s ease;
            }

            .sidebar ul li a {
                color: #ffffff;
                text-decoration: none;
                display: flex;
                align-items: center;
                padding: 12px 15px;
                font-weight: 500;
                border-radius: 10px;
                transition: all 0.3s ease;
            }

            .sidebar ul li a i {
                margin-right: 12px;
                font-size: 1.2rem;
                width: 25px;
                text-align: center;
                color: #00ffd5;
            }

            .sidebar ul li:hover {
                background: rgba(0, 255, 213, 0.1);
            }

            .sidebar ul li.active {
                background: rgba(0, 255, 213, 0.2);
                border-left: 4px solid #00ffd5;
            }

            .sidebar ul li.active a {
                color: #00ffd5;
                font-weight: 600;
            }

            .sidebar ul li a:hover {
                background: rgba(0, 255, 213, 0.05);
                transform: translateX(5px);
            }

            /* Sidebar Hidden (toggle) */
            .sidebar.hide {
                transform: translateX(-100%);
            }

            /* Main Content - WHITE BACKGROUND */
            .main-content {
                margin-left: 280px;
                padding: 30px;
                transition: all 0.3s ease;
                min-height: 100vh;
                background-color: #ffffff;
            }

            .main-content.full {
                margin-left: 0;
            }

            .page-header {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 30px;
                padding-bottom: 15px;
                border-bottom: 2px solid #e0e0e0;
            }

            .page-title {
                color: #1a535c;
                font-weight: 700;
                font-size: 2.2rem;
                display: flex;
                align-items: center;
            }

            .page-title i {
                color: #00ffd5;
                margin-right: 15px;
                font-size: 2rem;
            }

            /* Stats Cards */
            .stats-container {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
                gap: 20px;
                margin-bottom: 30px;
            }

            .stat-card {
                background: #ffffff;
                border-radius: 15px;
                padding: 25px;
                text-align: center;
                box-shadow: 0 5px 15px rgba(0, 0, 0, 0.08);
                border-left: 5px solid #00ffd5;
                transition: all 0.3s ease;
                border: 1px solid #e0e0e0;
            }

            .stat-card:hover {
                transform: translateY(-5px);
                box-shadow: 0 10px 20px rgba(0, 255, 213, 0.15);
            }

            .stat-icon {
                font-size: 2.5rem;
                color: #00ffd5;
                margin-bottom: 15px;
            }

            .stat-number {
                font-size: 2.2rem;
                font-weight: 800;
                color: #1a535c;
                margin-bottom: 5px;
            }

            .stat-label {
                color: #666666;
                font-weight: 600;
                font-size: 0.9rem;
            }

            /* Table Container */
            .table-container {
                background: #ffffff;
                border-radius: 15px;
                padding: 25px;
                box-shadow: 0 5px 15px rgba(0, 0, 0, 0.08);
                margin-bottom: 30px;
                border: 1px solid #e0e0e0;
            }

            .table-header {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 20px;
                padding-bottom: 15px;
                border-bottom: 1px solid #e0e0e0;
            }

            .table-title {
                color: #1a535c;
                font-weight: 700;
                font-size: 1.5rem;
                margin: 0;
            }

            .table-actions {
                display: flex;
                gap: 10px;
            }

            .search-box {
                position: relative;
            }

            .search-box input {
                padding: 8px 15px 8px 35px;
                border-radius: 20px;
                border: 1px solid #ddd;
                width: 250px;
                transition: all 0.3s ease;
                background: #ffffff;
                color: #333333;
            }

            .search-box input:focus {
                border-color: #00ffd5;
                box-shadow: 0 0 0 0.2rem rgba(0, 255, 213, 0.25);
                outline: none;
            }

            .search-box input::placeholder {
                color: #888888;
            }

            .search-box i {
                position: absolute;
                left: 12px;
                top: 50%;
                transform: translateY(-50%);
                color: #888888;
            }

            /* Enhanced Table */
            .table {
                margin-bottom: 0;
                color: #333333;
            }

            .table th {
                background: #1a535c;
                color: #ffffff;
                text-align: center;
                vertical-align: middle;
                padding: 15px 10px;
                font-weight: 600;
                border: none;
            }

            .table td {
                background: #ffffff;
                text-align: center;
                vertical-align: middle;
                padding: 12px 10px;
                border-bottom: 1px solid #e0e0e0;
                color: #333333;
            }

            .table tbody tr {
                transition: all 0.3s ease;
            }

            .table tbody tr:hover {
                background-color: #f8fdfc;
                transform: scale(1.005);
            }

            /* Status Badges */
            .badge {
                padding: 6px 12px;
                border-radius: 20px;
                font-weight: 600;
                font-size: 0.8rem;
            }

            .bg-success {
                background: linear-gradient(45deg, #28a745, #20c997) !important;
            }

            .bg-warning {
                background: linear-gradient(45deg, #ffc107, #fd7e14) !important;
                color: #000000 !important;
            }

            .bg-danger {
                background: linear-gradient(45deg, #dc3545, #c82333) !important;
            }

            .bg-info {
                background: linear-gradient(45deg, #17a2b8, #138496) !important;
            }

            .bg-light {
                background: #f8f9fa !important;
                color: #333333 !important;
                border: 1px solid #dee2e6;
            }

            /* Buttons */
            .btn {
                border-radius: 20px;
                padding: 6px 15px;
                font-weight: 600;
                transition: all 0.3s ease;
                border: none;
            }

            .btn-sm {
                padding: 5px 12px;
                font-size: 0.85rem;
            }

            .btn-success {
                background: linear-gradient(45deg, #28a745, #20c997);
            }

            .btn-danger {
                background: linear-gradient(45deg, #dc3545, #c82333);
            }

            .btn-info {
                background: linear-gradient(45deg, #17a2b8, #138496);
            }

            .btn:hover {
                transform: translateY(-2px);
                box-shadow: 0 5px 10px rgba(0, 0, 0, 0.15);
            }

            /* Action Buttons */
            .action-buttons {
                display: flex;
                gap: 8px;
                justify-content: center;
                flex-wrap: wrap;
            }

            /* Footer */
            footer {
                background: #1c1c1c;
                color: #ffffff;
                padding: 30px 20px;
                text-align: center;
                border-radius: 15px 15px 0 0;
                margin-top: 30px;
                border-top: 2px solid #00ffd5;
            }

            footer a {
                color: #00ffd5;
                text-decoration: none;
                margin: 0 8px;
                transition: all 0.3s ease;
            }

            footer a:hover {
                color: #ffffff;
                text-decoration: underline;
            }

            /* Alert */
            .alert-danger {
                background: #dc3545;
                color: #ffffff;
                border: none;
                border-radius: 10px;
                margin-top: 20px;
            }

            /* Responsive Design */
            @media (max-width: 992px) {
                .sidebar {
                    width: 240px;
                }

                .main-content {
                    margin-left: 260px;
                }

                .search-box input {
                    width: 200px;
                }
            }

            @media (max-width: 768px) {
                .sidebar {
                    width: 220px;
                }

                .main-content {
                    margin-left: 0;
                    padding: 20px 15px;
                }

                .page-title {
                    font-size: 1.8rem;
                }

                .stats-container {
                    grid-template-columns: 1fr;
                }

                .table-header {
                    flex-direction: column;
                    align-items: flex-start;
                    gap: 15px;
                }

                .search-box input {
                    width: 100%;
                }

                .table-responsive {
                    font-size: 0.9rem;
                }

                .action-buttons {
                    flex-direction: column;
                    align-items: center;
                }
            }
        </style>
    </head>

    <body>

        <!-- Navbar -->
        <nav class="navbar navbar-expand-lg navbar-dark fixed-top">
            <div class="container-fluid">
                <button id="toggleSidebar"><i class="fas fa-bars"></i></button>
                <a class="navbar-brand" href="#">
                    <i class="fas fa-heartbeat"></i>CarePlus+ Admin
                </a>
                <div class="ms-auto d-flex align-items-center">
                    <div class="admin-info me-3">
                        <i class="fas fa-user-circle me-2" style="font-size:1.5rem;"></i>
                        <span><%= adminName%></span>
                    </div>
                    <form action="AdminLogout" method="post" style="display:inline;">
                        <button type="submit" class="btn btn-logout">
                            <i class="fas fa-sign-out-alt me-1"></i> Logout
                        </button>
                    </form>
                </div>
            </div>
        </nav>

        <!-- Sidebar -->
        <div class="sidebar" id="sidebar">
            <div class="sidebar-header">
                <h5>Admin Panel</h5>
            </div>
            <ul>
                <li><a href="admin_dashboard.jsp"><i class="fas fa-home"></i> Dashboard</a></li>
                <li><a href="admin_appointments.jsp"><i class="fas fa-calendar-check"></i> Appointments</a></li>
                <li><a href="ManageDoctors.jsp"><i class="fas fa-user-md"></i> Doctors</a></li>
                <li><a href="admin_queries.jsp"><i class="fas fa-question-circle"></i> Queries</a></li>
                <li><a href="admin_orders.jsp"><i class="fas fa-pills"></i> Medicine Orders</a></li>
                <li class="active"><a href="admin_lab.jsp"><i class="fas fa-flask"></i> Lab Tests</a></li>
                <li><a href="EmergencyRequest.jsp"><i class="fas fa-ambulance"></i> Emergency</a></li>
                <li><a href="Settings.jsp"><i class="fas fa-cog"></i> Change Password</a></li>
            </ul>
        </div>

        <!-- Main Content - WHITE BACKGROUND -->
        <div class="main-content" id="mainContent">
            <div class="page-header">
                <h1 class="page-title">
                    <i class="fas fa-flask"></i> Lab Test Management
                </h1>
                <div class="table-actions">
                    <div class="search-box">
                        <i class="fas fa-search"></i>
                        <input type="text" placeholder="Search lab tests...">
                    </div>
                </div>
            </div>

            <!-- Stats Cards -->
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
                                String countQuery = "SELECT COUNT(*) as total FROM lab_bookings";
                                Statement countSt = con.createStatement();
                                ResultSet countRs = countSt.executeQuery(countQuery);
                                if (countRs.next()) {
                                    out.print(countRs.getInt("total"));
                                }
                                con.close();
                            } catch (Exception e) {
                                out.print("0");
                            }
                        %>
                    </div>
                    <div class="stat-label">Total Requests</div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon">
                        <i class="fas fa-clock"></i>
                    </div>
                    <div class="stat-number">
                        <%
                            try {
                                Class.forName("com.mysql.cj.jdbc.Driver");
                                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/careplus", "root", "Samim");
                                String pendingQuery = "SELECT COUNT(*) as pending FROM lab_bookings WHERE status = 'pending'";
                                Statement pendingSt = con.createStatement();
                                ResultSet pendingRs = pendingSt.executeQuery(pendingQuery);
                                if (pendingRs.next()) {
                                    out.print(pendingRs.getInt("pending"));
                                }
                                con.close();
                            } catch (Exception e) {
                                out.print("0");
                            }
                        %>
                    </div>
                    <div class="stat-label">Pending</div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon">
                        <i class="fas fa-check-circle"></i>
                    </div>
                    <div class="stat-number">
                        <%
                            try {
                                Class.forName("com.mysql.cj.jdbc.Driver");
                                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/careplus", "root", "Samim");
                                String approvedQuery = "SELECT COUNT(*) as approved FROM lab_bookings WHERE status = 'approved'";
                                Statement approvedSt = con.createStatement();
                                ResultSet approvedRs = approvedSt.executeQuery(approvedQuery);
                                if (approvedRs.next()) {
                                    out.print(approvedRs.getInt("approved"));
                                }
                                con.close();
                            } catch (Exception e) {
                                out.print("0");
                            }
                        %>
                    </div>
                    <div class="stat-label">Approved</div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon">
                        <i class="fas fa-times-circle"></i>
                    </div>
                    <div class="stat-number">
                        <%
                            try {
                                Class.forName("com.mysql.cj.jdbc.Driver");
                                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/careplus", "root", "Samim");
                                String rejectedQuery = "SELECT COUNT(*) as rejected FROM lab_bookings WHERE status = 'rejected'";
                                Statement rejectedSt = con.createStatement();
                                ResultSet rejectedRs = rejectedSt.executeQuery(rejectedQuery);
                                if (rejectedRs.next()) {
                                    out.print(rejectedRs.getInt("rejected"));
                                }
                                con.close();
                            } catch (Exception e) {
                                out.print("0");
                            }
                        %>
                    </div>
                    <div class="stat-label">Rejected</div>
                </div>
            </div>

            <div class="table-container">
                <div class="table-header">
                    <h3 class="table-title">All Lab Test Requests</h3>
                </div>

                <%
                    String DB_URL = "jdbc:mysql://localhost:3306/careplus";
                    String DB_USER = "root";
                    String DB_PASS = "Samim";

                    try {
                        Class.forName("com.mysql.cj.jdbc.Driver");
                        Connection con = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
                        String sql = "SELECT b.id, b.user_email, t.test_name, b.status, b.booking_date "
                                + "FROM lab_bookings b JOIN lab_tests t ON b.test_id = t.id ORDER BY b.booking_date DESC";
                        PreparedStatement pst = con.prepareStatement(sql);
                        ResultSet rs = pst.executeQuery();
                %>

                <div class="table-responsive">
                    <table class="table table-hover align-middle">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>User Email</th>
                                <th>Test Name</th>
                                <th>Status</th>
                                <th>Booking Date</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                while (rs.next()) {
                                    String status = rs.getString("status");
                                    String statusClass = "";

                                    if ("approved".equalsIgnoreCase(status)) {
                                        statusClass = "bg-success";
                                    } else if ("rejected".equalsIgnoreCase(status)) {
                                        statusClass = "bg-danger";
                                    } else if ("completed".equalsIgnoreCase(status) || "report sent".equalsIgnoreCase(status)) {
                                        statusClass = "bg-info";
                                    } else {
                                        statusClass = "bg-warning";
                                    }
                            %>
                            <tr>
                                <td><strong>#<%= rs.getInt("id")%></strong></td>
                                <td><%= rs.getString("user_email")%></td>
                                <td>
                                    <div class="d-flex align-items-center">
                                        <i class="fas fa-vial me-2" style="color:#00ffd5;"></i>
                                        <%= rs.getString("test_name")%>
                                    </div>
                                </td>
                                <td>
                                    <span class="badge <%= statusClass%>">
                                        <i class="fas <%=status.equals("approved") ? "fa-check"
                                        : status.equals("rejected") ? "fa-times"
                                                : status.equals("completed") ? "fa-file-medical" : "fa-clock"%> me-1"></i>
                                        <%= status.substring(0, 1).toUpperCase() + status.substring(1)%>
                                    </span>
                                </td>
                                <td><%= rs.getTimestamp("booking_date")%></td>
                                <td>
                                    <div class="action-buttons">
                                        <form action="./AdminLabServlet" method="post" style="display:inline;">
                                            <input type="hidden" name="booking_id" value="<%= rs.getInt("id")%>">
                                            <input type="hidden" name="action" value="approve">
                                            <button type="submit" class="btn btn-success btn-sm">
                                                <i class="fas fa-check me-1"></i>Approve
                                            </button>
                                        </form>
                                        <form action="./AdminLabServlet" method="post" style="display:inline;">
                                            <input type="hidden" name="booking_id" value="<%= rs.getInt("id")%>">
                                            <input type="hidden" name="action" value="reject">
                                            <button type="submit" class="btn btn-danger btn-sm">
                                                <i class="fas fa-times me-1"></i>Reject
                                            </button>
                                        </form>
                                        <form action="upload_report.jsp" method="get" style="display:inline;">
                                            <input type="hidden" name="booking_id" value="<%= rs.getInt("id")%>">
                                            <button type="submit" class="btn btn-info btn-sm">
                                                <i class="fas fa-upload me-1"></i>Upload Report
                                            </button>
                                        </form>
                                    </div>
                                </td>
                            </tr>
                            <%
                                }
                                rs.close();
                                pst.close();
                                con.close();
                            %>
                        </tbody>
                    </table>
                </div>

                <%
                    } catch (Exception e) {
                        out.println("<div class='alert alert-danger mt-3'>Error: " + e.getMessage() + "</div>");
                    }
                %>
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

        <!-- Sidebar Toggle Script -->
        <script>
                    const toggleBtn = document.getElementById('toggleSidebar');
                    const sidebar = document.getElementById('sidebar');
                    const mainContent = document.getElementById('mainContent');
                    toggleBtn.addEventListener('click', function() {
                    sidebar.classList.toggle('hide');
                            mainContent.classList.toggle('full');
                            });
        // Add active class to current page in sidebar
                    document.addEventListener('DOMContentLoaded', function() {
                    const currentPage = window.location.pathname.split('/').pop();
                            const sidebarLinks = document.querySelectorAll('.sidebar ul li a');
                            sidebarLinks.forEach(function(link) {
                            if (link.getAttribute('href') === currentPage) {
                            link.parentElement.classList.add('active');
                            }
                            });
                            });
        // Search functionality
                    document.querySelector('.search-box input').addEventListener('input', function(e) {
            const searchTerm = e.target.value.toLowerCase();
                    const tableRows = document.querySelectorAll('.table tbody tr');
                    tableRows.forEach(function(row) {
                    const text = row.textContent.toLowerCase();
                            if (text.includes(searchTerm)) {
                    row.style.display = '';
                    } else {
                    row.style.display = 'none';
                    }
                    });
                    });
        // Add confirmation for reject action
                    document.querySelectorAll('.btn-danger').forEach(button = > {
            button.addEventListener('click', function(e) {
            if (!confirm('Are you sure you want to reject this lab test request?')) {
            e.preventDefault();
            }
            });
                    });
        </script>

    </body>
</html>