<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="javax.servlet.http.HttpSession" %>
<%
    HttpSession currentSession = request.getSession(false);
    if (currentSession == null || currentSession.getAttribute("adminName") == null) {
        response.sendRedirect("AdminLogin.jsp");
        return;
    }
    String adminName = (String) currentSession.getAttribute("adminName");
    String bookingId = request.getParameter("booking_id");
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Upload Report | CarePlus+</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">

<style>
/* Body background */
body {
    margin: 0;
    background: linear-gradient(135deg, #74ebd5, #ACB6E5);
    font-family: 'Poppins', sans-serif;
    min-height: 100vh;
    display: flex;
}

/* Sidebar */
.sidebar {
    width: 240px;
    background: rgba(0, 0, 0, 0.6);
    backdrop-filter: blur(12px);
    padding-top: 20px;
    display: flex;
    flex-direction: column;
    position: fixed;
    height: 100%;
}

.sidebar h3 {
    color: white;
    text-align: center;
    margin-bottom: 20px;
    font-weight: 700;
}

.sidebar a {
    display: block;
    color: white;
    text-decoration: none;
    padding: 12px 20px;
    margin: 6px 15px;
    border-radius: 8px;
    transition: all 0.3s ease;
    font-weight: 500;
}

.sidebar a:hover, .sidebar a.active {
    background: linear-gradient(90deg, #007bff, #6610f2);
    color: #fff;
    transform: translateX(5px);
}

/* Top Navbar */
.topbar {
    margin-left: 240px;
    background: rgba(255, 255, 255, 0.2);
    backdrop-filter: blur(8px);
    padding: 15px 25px;
    color: #fff;
    display: flex;
    justify-content: space-between;
    align-items: center;
    position: fixed;
    width: calc(100% - 240px);
    z-index: 10;
    box-shadow: 0 4px 10px rgba(0,0,0,0.1);
}

/* Main content */
.main-content {
    margin-left: 240px;
    margin-top: 80px;
    flex: 1;
    padding: 40px;
}

/* Upload Box */
.upload-card {
    background: rgba(255, 255, 255, 0.15);
    border-radius: 20px;
    padding: 40px;
    color: white;
    text-align: center;
    backdrop-filter: blur(20px);
    box-shadow: 0 8px 40px rgba(0,0,0,0.2);
    animation: fadeIn 0.8s ease;
}

.upload-icon {
    width: 90px;
    height: 90px;
    background: linear-gradient(135deg, #007bff, #6610f2);
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    margin: 0 auto 20px;
    font-size: 2.5rem;
    color: white;
}

.upload-btn {
    background: linear-gradient(135deg, #007bff, #6610f2);
    border: none;
    border-radius: 12px;
    padding: 15px;
    color: white;
    font-weight: 600;
    font-size: 1rem;
    width: 100%;
    margin-top: 20px;
    transition: all 0.3s ease;
}

.upload-btn:hover {
    transform: translateY(-3px);
    box-shadow: 0 8px 25px rgba(0, 0, 0, 0.3);
}

/* File Input */
.file-input {
    border: 2px dashed rgba(255, 255, 255, 0.5);
    border-radius: 15px;
    height: 150px;
    display: flex;
    flex-direction: column;
    justify-content: center;
    align-items: center;
    color: white;
    cursor: pointer;
    transition: 0.3s ease;
    margin: 20px 0;
    position: relative;
}

.file-input:hover {
    background: rgba(255, 255, 255, 0.1);
}

.file-input input {
    position: absolute;
    width: 100%;
    height: 100%;
    opacity: 0;
}

/* Animations */
@keyframes fadeIn {
    from { opacity: 0; transform: translateY(20px); }
    to { opacity: 1; transform: translateY(0); }
}

.footer {
    margin-left: 240px;
    text-align: center;
    padding: 15px;
    color: white;
    background: rgba(0, 0, 0, 0.3);
}
</style>
</head>

<body>

<!-- Sidebar -->
<div class="sidebar">
    <h3>⚕️ CarePlus+</h3>
    <a href="admin_dashboard.jsp"><i class="fa fa-home me-2"></i>Dashboard</a>
    <a href="admin_lab.jsp"><i class="fa fa-vial me-2"></i>Lab Tests</a>
    <a href="admin_appointments.jsp"><i class="fa fa-calendar-check me-2"></i>Appointments</a>
    <a href="admin_emergency.jsp"><i class="fa fa-ambulance me-2"></i>Emergency</a>
    <a href="admin_reports.jsp" class="active"><i class="fa fa-file-medical me-2"></i>Reports</a>
    <a href="AdminLogout.jsp"><i class="fa fa-sign-out-alt me-2"></i>Logout</a>
</div>

<!-- Top Navbar -->
<div class="topbar">
    <h4>Upload Medical Report</h4>
    <div class="admin-info">
        <i class="fa fa-user-circle"></i> Welcome, <%= adminName %>
    </div>
</div>

<!-- Main Content -->
<div class="main-content">
    <div class="upload-card">
        <div class="upload-icon"><i class="fas fa-file-medical"></i></div>
        <h3>Attach Report for Booking ID: <%= bookingId != null ? bookingId : "N/A" %></h3>
        <p>Please upload the medical report file and send it to the patient.</p>

        <form action="UploadReportServlet" method="post" enctype="multipart/form-data">
            <input type="hidden" name="booking_id" value="<%= bookingId %>">

            <div class="file-input">
                <i class="fas fa-cloud-upload-alt fa-2x mb-2"></i>
                <p>Drag & drop or click to upload</p>
                <input type="file" name="report_file" accept=".pdf,.jpg,.png,.doc,.docx" required>
            </div>

            <button type="submit" class="upload-btn">
                <i class="fas fa-upload"></i> Upload & Send Report
            </button>
        </form>
    </div>
</div>

<!-- Footer -->
<div class="footer">
    &copy; 2025 CarePlus+. All Rights Reserved.
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
