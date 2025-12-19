<%@ page import="java.sql.*" %>
<%@ page import="java.io.*" %>
<%@ page import="javax.servlet.http.HttpSession" %>
<%
    com.in.model.User user = (com.in.model.User) session.getAttribute("Session_user");
    if(user == null){
        response.sendRedirect("login.jsp");
        return;
    }
    String userName = user.getName();
    String userEmail = user.getEmail(); // use email to fetch prescriptions
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>View Prescriptions - CarePlus+</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
<style>
/* same styles as your previous doctor view page */
body { font-family: Arial, sans-serif; background:#f4f4f4; margin:0; display:flex; flex-direction:column; min-height:100vh; color:#1c1c1c; }
.navbar { background:#1c1c1c; }
.navbar-brand { color:#00ffd5 !important; font-weight:bold; }
.btn-logout { background:#00ffd5; color:#1c1c1c; border-radius:10px; font-weight:600; }
.user-info { display:flex; align-items:center; }

.content-wrapper { display:flex; flex:1; }
.sidebar { width:220px; background-color:#1c1c1c; padding-top:80px; border-right:1px solid #00ffd5; min-height:100vh; position:fixed; }
.sidebar ul { list-style:none; padding:0; margin:0; }
.sidebar ul li { padding:15px 20px; border-bottom:1px solid rgba(0,255,213,0.2); }
.sidebar ul li a { color:#fff; text-decoration:none; display:block; }
.sidebar ul li a i { margin-right:10px; color:#00ffd5; }
.sidebar ul li:hover { background: rgba(0,255,213,0.1); border-radius:8px; }

.main-content { flex:1; margin-left:220px; padding:40px; }
.main-content h2 { color:#00bfa5; font-weight:bold; margin-bottom:20px; }

.table thead { background:#00bfa5; color:#fff; }
.table tbody tr:nth-child(even) { background:#f9f9f9; }

footer { background:#1c1c1c; color:#fff; padding:30px 20px; text-align:center; border-radius:20px 20px 0 0; }
footer a { color:#00ffd5; text-decoration:none; margin:0 5px; }
footer a:hover { text-decoration:underline; }
</style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark fixed-top">
<div class="container-fluid">
<a class="navbar-brand" href="#">CarePlus+</a>
<div class="ms-auto user-info">
    <i class="bi bi-person-circle" style="color:#00ffd5; font-size:1.5rem;"></i><%= "&nbsp;w" %>
    <span class="text-white me-3"><%= userName %></span>
   <form action="./logout" method="post">
    <button type="submit" class="btn" 
            style="background-color: #00ffd5; color: #1c1c1c; border-radius: 10px; font-weight: 600;">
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
    <h5 style="color:#00ffd5; text-align:center; padding: 15px 0; border-bottom:1px solid rgba(0,255,213,0.2);">User Pannel</h5>
    <ul>
        <li><a href="Profile.jsp"><i class="bi bi-person-circle"></i> Profile</a></li>
        <li><a href="UploadPrecription.jsp"><i class="bi bi-file-earmark-medical-fill"></i> Upload Prescription</a></li>
        <li><a href="viewPrescriptions.jsp"><i class="bi bi-journal-medical"></i> My Prescription</a></li>
        <li><a href="settings.jsp"><i class="bi bi-gear-fill"></i>Change Password </a></li>
    </ul>
</div>


<!-- Main Content -->
<div class="main-content">
<br><br>
<h2>Uploaded Prescriptions</h2>
<p>Here you can view all your uploaded prescriptions.</p>

<table class="table table-bordered">
    <thead>
        <tr>
            <th>ID</th>
            <th>Patient Name</th>
            <th>Age</th>
            <th>File</th>
            <th>Uploaded Time</th>
        </tr>
    </thead>
    <tbody>
        <%
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/careplus","root","Samim");
               PreparedStatement ps = con.prepareStatement(
    "SELECT * FROM prescriptions WHERE user_email=? ORDER BY upload_time DESC"
);
ps.setString(1, userEmail);

                ResultSet rs = ps.executeQuery();

                while(rs.next()) {
                    int id = rs.getInt("id");
                    String name = rs.getString("patient_name");
                    int age = rs.getInt("patient_age");
                    String path = rs.getString("file_path");
                    Timestamp time = rs.getTimestamp("upload_time");
        %>
        <tr>
            <td><%= id %></td>
            <td><%= name %></td>
            <td><%= age %></td>
            <td>
                <a href="<%= path %>" target="_blank" class="btn btn-primary btn-sm">
                    <i class="bi bi-eye"></i> View
                </a>
            </td>
            <td><%= time %></td>
        </tr>
        <%
                }
                rs.close();
                ps.close();
                con.close();
            } catch(Exception e) {
                out.println("<tr><td colspan='5'>Error: "+e.getMessage()+"</td></tr>");
            }
        %>
    </tbody>
</table>
</div>
</div>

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
