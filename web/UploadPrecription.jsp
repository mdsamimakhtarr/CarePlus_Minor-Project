<%@ page import="javax.servlet.http.HttpSession" %>
<%
    // Get user session
    com.in.model.User user = (com.in.model.User) session.getAttribute("Session_user");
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
        <title>Upload Prescription - CarePlus+</title>

        <!-- Bootstrap CSS -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
        <!-- Bootstrap Icons -->
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">

        <style>
            body {
                font-family: Arial, sans-serif;
                margin: 0;
                display: flex;
                flex-direction: column;
                min-height: 100vh;
                background: #f4f4f4;
            }

            /* Navbar */
            .navbar { background-color: #1c1c1c; }
            .navbar-brand { color: #00ffd5 !important; font-weight:bold; }
            .btn-logout { 
                background: #00ffd5; 
                color: #1c1c1c; 
                border-radius: 10px; 
                font-weight:600; 
                transition: all 0.3s ease;
            }
            .btn-logout:hover { 
                background: #00695c; 
                color:#fff; 
                transform: scale(1.05); 
            }
            .user-info { display:flex; align-items:center; }

            /* Layout */
            .content-wrapper { 
                flex: 1; 
                display: flex; 
                flex-wrap: wrap; 
                margin-top: 56px; /* space for fixed navbar */
            }

            /* Sidebar */
            .sidebar {
                flex: 0 0 220px;
                background-color: #1c1c1c;
                padding-top: 20px;
                border-right: 1px solid #00ffd5;
                min-height: calc(100vh - 56px);
                position: sticky;
                top: 56px;
            }
            .sidebar h5 {
                color:#00ffd5; 
                text-align:center; 
                padding: 15px 0; 
                border-bottom:1px solid rgba(0,255,213,0.2);
            }
            .sidebar ul { list-style: none; padding: 0; margin: 0; }
            .sidebar ul li { padding: 12px 20px; border-bottom: 1px solid rgba(0,255,213,0.2); }
            .sidebar ul li a { color: #fff; text-decoration: none; display: block; }
            .sidebar ul li a i { margin-right: 10px; color: #00ffd5; }
            .sidebar ul li:hover { background: rgba(0,255,213,0.1); border-radius:8px; }

            /* Main content */
            .main-content {
                flex: 1;
                padding: 30px;
                color: #1c1c1c;
                min-width: 0; /* prevents overflow */
            }
            .main-content h2 { color: #00695c; font-weight:bold; }
            .main-content p { font-size:1.1rem; }

            /* Upload Box */
            .upload-box {
                background: #fff;
                color: #1c1c1c;
                border-radius: 15px;
                padding: 30px;
                width: 100%;
                box-shadow: 0 10px 20px rgba(0,0,0,0.2);
                margin-top: 20px;
            }
            .upload-box h3 { color: #00695c; font-weight:bold; margin-bottom:20px; }
            .upload-box label { color: #1c1c1c; font-weight:500; }
            .upload-box .form-control { border-radius:10px; }
            .upload-box .btn-success {
                background: #00ffd5;
                color: #1c1c1c;
                font-weight:600;
                border-radius: 25px;
                transition: all 0.3s ease;
            }
            .upload-box .btn-success:hover {
                background: #00695c;
                color: #fff;
                transform: scale(1.05);
            }

            /* Footer */
            footer {
                background-color: #1c1c1c;
                color: white;
                padding: 20px;
                text-align: center;
                width: 100%;
                margin-top: auto;
            }
            footer a { 
                color: #00ffd5; 
                text-decoration: none; 
                margin: 0 5px; 
            }
            footer a:hover { text-decoration: underline; }

            /* Responsive */
            @media (max-width: 992px) {
                .sidebar { 
                    flex: 0 0 100%; 
                    min-height: auto; 
                    position: relative; 
                    top: 0; 
                }
                .main-content { margin-left: 0; }
            }
        </style>
    </head>
    <body>

        <!-- Navbar -->
        <nav class="navbar navbar-expand-lg navbar-dark fixed-top">
            <div class="container-fluid">
                <a class="navbar-brand" href="#">CarePlus+</a>
                <div class="ms-auto user-info">
                    <i class="bi bi-person-circle" style="color:#00ffd5;"></i> 
                    <span class="text-white me-3"><%= userName%></span>
                    <form action="./logout" method="post" style="display:inline;">
                        <button type="submit" class="btn btn-logout">
                            <i class="bi bi-box-arrow-right"></i> Logout
                        </button>
                    </form>
                </div>
            </div>
        </nav>

        <!-- Content Wrapper -->
        <div class="content-wrapper">
            <!-- Sidebar -->
            <div class="sidebar">
                <h5>Our Services</h5>
                <ul>
                    <li><a href="Profile.jsp"><i class="bi bi-person-circle"></i> Profile</a></li>
                    <li><a href="UploadPrecription.jsp"><i class="bi bi-file-earmark-medical-fill"></i> Upload Prescription</a></li>
                    <li><a href="viewPrescriptions.jsp"><i class="bi bi-journal-medical"></i> My Prescription</a></li>
                    <li><a href="settings.jsp"><i class="bi bi-gear-fill"></i> Change Password </a></li>
                </ul>
            </div>

            <!-- Main Content -->
            <div class="main-content">
                <h2>Upload Your Prescription</h2>
                <p>Please fill in the details and upload your prescription below:</p>

                <div class="upload-box">
                    <form action="UploadPrescriptionServlet" method="post" enctype="multipart/form-data">
                        <div class="mb-3">
                            <label for="patientName" class="form-label">Patient Name</label>
                            <input type="text" name="patientName" class="form-control" required>
                        </div>
                        <div class="mb-3">
                            <label for="patientAge" class="form-label">Age</label>
                            <input type="number" name="patientAge" class="form-control" required>
                        </div>
                        <div class="mb-3">
                            <label for="prescriptionFile" class="form-label">Upload Prescription (PDF / Image)</label>
                            <input type="file" name="prescriptionFile" class="form-control" accept=".jpg,.jpeg,.png,.pdf" required>
                        </div>
                        <button type="submit" class="btn btn-success">
                            <i class="bi bi-cloud-arrow-up"></i> Upload
                        </button>
                    </form>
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
    </body>
</html>
