<%@ page import="java.sql.*, com.in.model.User, java.util.HashMap, java.util.Map" %>
<%
    User user = (User) session.getAttribute("Session_user");
    if(user == null){
        response.sendRedirect("login.jsp");
        return;
    }
    String userName = user.getName();
    String userEmail = user.getEmail();
    String msg = request.getParameter("msg");
    
    // Create a Map to store doctor names and their image URLs
    Map<String, String> doctorImages = new HashMap<String, String>();
    
    // Add hardcoded image URLs for doctors
    doctorImages.put("Dr. Rajesh Kumar", "https://images.unsplash.com/photo-1612349317150-e413f6a5b16d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NHx8ZG9jdG9yfGVufDB8fDB8fHww&auto=format&fit=crop&w=500&q=60");
    doctorImages.put("Dr. Priya Sharma", "https://images.unsplash.com/photo-1559839734-2b71ea197ec2?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8M3x8ZG9jdG9yfGVufDB8fDB8fHww&auto=format&fit=crop&w=500&q=60");
    doctorImages.put("Dr. Amit Verma", "https://images.unsplash.com/photo-1582750433449-648ed127bb54?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTB8fGRvY3RvcnxlbnwwfHwwfHx8MA%3D%3D&auto=format&fit=crop&w=500&q=60");
    doctorImages.put("Dr. Sunita Gupta", "https://images.unsplash.com/photo-1594824947933-d0501ba2fe65?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTV8fGRvY3RvcnxlbnwwfHwwfHx8MA%3D%3D&auto=format&fit=crop&w=500&q=60");
    doctorImages.put("Dr. Ravi Singh", "https://images.unsplash.com/photo-1622253692010-333f2da6031d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MjB8fGRvY3RvcnxlbnwwfHwwfHx8MA%3D%3D&auto=format&fit=crop&w=500&q=60");
    doctorImages.put("Dr. Meera Joshi", "https://images.unsplash.com/photo-1551601651-2a8555f1a136?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MjN8fGRvY3RvcnxlbnwwfHwwfHx8MA%3D%3D&auto=format&fit=crop&w=500&q=60");
    doctorImages.put("Dr. Anil Khanna", "https://images.unsplash.com/photo-1612349317150-e413f6a5b16d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NHx8ZG9jdG9yfGVufDB8fDB8fHww&auto=format&fit=crop&w=500&q=60");
    doctorImages.put("Dr. Ananya Mehta", "https://images.unsplash.com/photo-1559839734-2b71ea197ec2?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8M3x8ZG9jdG9yfGVufDB8fDB8fHww&auto=format&fit=crop&w=500&q=60");
    doctorImages.put("Dr. Karan Kapoor", "https://images.unsplash.com/photo-1582750433449-648ed127bb54?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTB8fGRvY3RvcnxlbnwwfHwwfHx8MA%3D%3D&auto=format&fit=crop&w=500&q=60");
    doctorImages.put("Dr. Sneha Reddy", "https://images.unsplash.com/photo-1594824947933-d0501ba2fe65?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTV8fGRvY3RvcnxlbnwwfHwwfHx8MA%3D%3D&auto=format&fit=crop&w=500&q=60");
    doctorImages.put("Dr. Mohit Verma", "https://images.unsplash.com/photo-1622253692010-333f2da6031d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MjB8fGRvY3RvcnxlbnwwfHwwfHx8MA%3D%3D&auto=format&fit=crop&w=500&q=60");
    doctorImages.put("Dr. Ritu Jain", "https://images.unsplash.com/photo-1551601651-2a8555f1a136?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MjN8fGRvY3RvcnxlbnwwfHwwfHx8MA%3D%3D&auto=format&fit=crop&w=500&q=60");
    doctorImages.put("Dr. Aditya Singh", "https://images.unsplash.com/photo-1612349317150-e413f6a5b16d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NHx8ZG9jdG9yfGVufDB8fDB8fHww&auto=format&fit=crop&w=500&q=60");
    doctorImages.put("Dr. Priyanka Sharma", "https://images.unsplash.com/photo-1559839734-2b71ea197ec2?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8M3x8ZG9jdG9yfGVufDB8fDB8fHww&auto=format&fit=crop&w=500&q=60");
    doctorImages.put("Dr. Rajiv Bansal", "https://images.unsplash.com/photo-1582750433449-648ed127bb54?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTB8fGRvY3RvcnxlbnwwfHwwfHx8MA%3D%3D&auto=format&fit=crop&w=500&q=60");
    doctorImages.put("Dr. Neha Gupta", "https://images.unsplash.com/photo-1594824947933-d0501ba2fe65?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTV8fGRvY3RvcnxlbnwwfHwwfHx8MA%3D%3D&auto=format&fit=crop&w=500&q=60");
    doctorImages.put("Dr. Vikram Patil", "https://images.unsplash.com/photo-1622253692010-333f2da6031d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MjB8fGRvY3RvcnxlbnwwfHwwfHx8MA%3D%3D&auto=format&fit=crop&w=500&q=60");
    doctorImages.put("Dr. Sanya Rao", "https://images.unsplash.com/photo-1551601651-2a8555f1a136?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MjN8fGRvY3RvcnxlbnwwfHwwfHx8MA%3D%3D&auto=format&fit=crop&w=500&q=60");
    doctorImages.put("Dr. Kunal Desai", "https://images.unsplash.com/photo-1612349317150-e413f6a5b16d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NHx8ZG9jdG9yfGVufDB8fDB8fHww&auto=format&fit=crop&w=500&q=60");
    doctorImages.put("Dr. Mehul Shah", "https://images.unsplash.com/photo-1559839734-2b71ea197ec2?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8M3x8ZG9jdG9yfGVufDB8fDB8fHww&auto=format&fit=crop&w=500&q=60");
    doctorImages.put("Dr. Anjali Verma", "https://images.unsplash.com/photo-1582750433449-648ed127bb54?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTB8fGRvY3RvcnxlbnwwfHwwfHx8MA%3D%3D&auto=format&fit=crop&w=500&q=60");
    doctorImages.put("Dr. Tanvi Kulkarni", "https://images.unsplash.com/photo-1594824947933-d0501ba2fe65?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTV8fGRvY3RvcnxlbnwwfHwwfHx8MA%3D%3D&auto=format&fit=crop&w=500&q=60");
    doctorImages.put("Dr. Harsh Chawla", "https://images.unsplash.com/photo-1622253692010-333f2da6031d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MjB8fGRvY3RvcnxlbnwwfHwwfHx8MA%3D%3D&auto=format&fit=crop&w=500&q=60");
    doctorImages.put("Dr. Rakesh Yadav", "https://images.unsplash.com/photo-1551601651-2a8555f1a136?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MjN8fGRvY3RvcnxlbnwwfHwwfHx8MA%3D%3D&auto=format&fit=crop&w=500&q=60");
    doctorImages.put("Dr. Pallavi Nair", "https://images.unsplash.com/photo-1612349317150-e413f6a5b16d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NHx8ZG9jdG9yfGVufDB8fDB8fHww&auto=format&fit=crop&w=500&q=60");
    doctorImages.put("Dr. Manish Agarwal", "https://images.unsplash.com/photo-1559839734-2b71ea197ec2?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8M3x8ZG9jdG9yfGVufDB8fDB8fHww&auto=format&fit=crop&w=500&q=60");
    doctorImages.put("Dr. Shweta Kapoor", "https://images.unsplash.com/photo-1582750433449-648ed127bb54?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTB8fGRvY3RvcnxlbnwwfHwwfHx8MA%3D%3D&auto=format&fit=crop&w=500&q=60");
    
    // Default image if doctor not found in the map
    String defaultImage = "https://images.unsplash.com/photo-1612349317150-e413f6a5b16d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NHx8ZG9jdG9yfGVufDB8fDB8fHww&auto=format&fit=crop&w=500&q=60";
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Book Doctor Appointment | CarePlus+</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style type="text/css">
        body {
            font-family: 'Poppins', sans-serif;
            background: #f8f9fa;
            margin: 0;
            padding: 0;
            min-height: 100vh;
            color: #333333;
        }

        /* Navbar */
        .top-navbar {
            background: #1c1c1c;
            color: #ffffff;
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 15px 30px;
            box-shadow: 0 4px 12px rgba(0, 255, 213, 0.1);
            position: sticky;
            top: 0;
            z-index: 1000;
            border-bottom: 2px solid #00ffd5;
        }

        .logo {
            display: flex;
            align-items: center;
            gap: 12px;
            font-weight: 700;
            font-size: 1.6rem;
            color: #00ffd5;
        }

        .logo i {
            font-size: 2rem;
            color: #00ffd5;
        }

        .user-info {
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .user-avatar {
            width: 42px;
            height: 42px;
            border-radius: 50%;
            background: linear-gradient(135deg, #00ffd5 0%, #00ccaa 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            color: #1c1c1c;
            font-weight: 600;
            border: 2px solid #00ffd5;
        }

        .top-navbar a.logout-btn {
            background: #00ffd5;
            color: #1c1c1c;
            padding: 8px 20px;
            border-radius: 20px;
            text-decoration: none;
            font-weight: 500;
            transition: all 0.3s ease;
            box-shadow: 0 4px 10px rgba(0, 255, 213, 0.3);
        }

        .top-navbar a.logout-btn:hover {
            background: #00e6c0;
            transform: translateY(-2px);
            box-shadow: 0 6px 15px rgba(0, 255, 213, 0.4);
        }

        /* Sidebar */
        .sidebar {
            width: 260px;
            background: #1c1c1c;
            color: #ffffff;
            position: fixed;
            top: 72px;
            bottom: 0;
            left: 0;
            padding-top: 25px;
            box-shadow: 4px 0 15px rgba(0, 255, 213, 0.1);
            z-index: 999;
            border-right: 2px solid #00ffd5;
        }

        .sidebar-header {
            padding: 0 25px 20px;
            border-bottom: 1px solid rgba(0, 255, 213, 0.2);
            margin-bottom: 10px;
        }

        .sidebar-header h3 {
            color: #00ffd5;
            font-size: 1.2rem;
            margin: 0;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .sidebar a {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 15px 25px;
            color: #e0e0e0;
            text-decoration: none;
            font-weight: 500;
            transition: all 0.3s ease;
            border-left: 4px solid transparent;
        }

        .sidebar a i {
            width: 20px;
            text-align: center;
            color: #00ffd5;
        }

        .sidebar a:hover, .sidebar a.active {
            background: rgba(0, 255, 213, 0.1);
            color: #00ffd5;
            border-left: 4px solid #00ffd5;
        }

        .sidebar a.active {
            background: rgba(0, 255, 213, 0.15);
            color: #00ffd5;
        }

        /* Main content - WHITE BACKGROUND */
        .main-content {
            margin-left: 280px;
            padding: 30px;
            background: #ffffff;
            min-height: calc(100vh - 72px);
        }

        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            background: #ffffff;
            padding: 20px 25px;
            border-radius: 15px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.08);
            border: 1px solid #e0e0e0;
        }

        h1 {
            color: #2c3e50;
            font-weight: 700;
            margin: 0;
            position: relative;
            padding-bottom: 10px;
        }

        h1:after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 0;
            width: 80px;
            height: 4px;
            background: #00ffd5;
            border-radius: 2px;
        }

        .search-box {
            display: flex;
            max-width: 400px;
            width: 100%;
        }

        .search-box input {
            border-radius: 25px 0 0 25px;
            padding: 12px 20px;
            border: 1px solid #ddd;
            border-right: none;
            width: 100%;
            font-family: 'Poppins', sans-serif;
            background: #ffffff;
            color: #333333;
        }

        .search-box input::placeholder {
            color: #888;
        }

        .search-box button {
            background: #00ffd5;
            color: #1c1c1c;
            border: none;
            border-radius: 0 25px 25px 0;
            padding: 0 20px;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .search-box button:hover {
            background: #00e6c0;
        }

        .msg { 
            text-align: center; 
            color: #28a745; 
            margin-bottom: 20px; 
            padding: 12px;
            background: #d4edda;
            border-radius: 10px;
            border-left: 4px solid #28a745;
        }
        
        .error { 
            text-align: center; 
            color: #dc3545; 
            margin-bottom: 20px; 
            padding: 12px;
            background: #f8d7da;
            border-radius: 10px;
            border-left: 4px solid #dc3545;
        }

        /* Doctor cards */
        .category {
            margin-bottom: 40px;
            background: #ffffff;
            border-radius: 15px;
            padding: 25px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.08);
            border: 1px solid #e0e0e0;
        }

        .category h2 {
            color: #2c3e50;
            margin-bottom: 25px;
            padding-bottom: 15px;
            border-bottom: 2px solid #e0e0e0;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 1.5rem;
        }

        .category h2 i {
            color: #00ffd5;
        }

        .doctors-container {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
            gap: 25px;
        }

        .doctor-card {
            background: #ffffff;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
            transition: all 0.4s ease;
            position: relative;
            border: 1px solid #e0e0e0;
        }

        .doctor-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 12px 25px rgba(0, 255, 213, 0.2);
            border-color: #00ffd5;
        }

        .doctor-image {
            width: 100%;
            height: 200px;
            object-fit: cover;
        }

        .doctor-image-container {
            position: relative;
            overflow: hidden;
        }

        .doctor-overlay {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 255, 213, 0.8);
            display: flex;
            align-items: center;
            justify-content: center;
            opacity: 0;
            transition: all 0.3s ease;
        }

        .doctor-card:hover .doctor-overlay {
            opacity: 1;
        }

        .quick-view {
            background: #ffffff;
            color: #00ffd5;
            padding: 8px 15px;
            border-radius: 20px;
            font-weight: 500;
            font-size: 0.9rem;
        }

        .doctor-info {
            padding: 20px;
        }

        .doctor-name {
            font-size: 1.3rem;
            font-weight: 600;
            margin-bottom: 5px;
            color: #2c3e50;
        }

        .doctor-specialty {
            color: #00ffd5;
            font-weight: 500;
            margin-bottom: 10px;
            display: flex;
            align-items: center;
            gap: 5px;
            font-size: 1rem;
        }

        .doctor-contact {
            display: flex;
            flex-direction: column;
            gap: 8px;
            margin-bottom: 15px;
        }

        .contact-item {
            display: flex;
            align-items: center;
            gap: 8px;
            color: #666666;
            font-size: 0.9rem;
        }

        .contact-item i {
            color: #00ffd5;
            width: 16px;
        }

        .appointment-form {
            margin-top: 15px;
            padding-top: 15px;
            border-top: 1px solid #e0e0e0;
        }

        .appointment-form input[type="date"] {
            width: 100%;
            padding: 10px 15px;
            border: 1px solid #ddd;
            border-radius: 8px;
            font-family: 'Poppins', sans-serif;
            margin-bottom: 12px;
            background: #ffffff;
            color: #333333;
            border: 1px solid #ddd;
        }

        .appointment-form button {
            width: 100%;
            padding: 12px;
            background: #00ffd5;
            color: #1c1c1c;
            border: none;
            border-radius: 8px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }

        .appointment-form button:hover {
            background: #00e6c0;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0, 255, 213, 0.4);
        }

        .rating {
            display: flex;
            align-items: center;
            gap: 5px;
            margin-top: 5px;
        }

        .rating i {
            color: #FFD700;
            font-size: 0.9rem;
        }

        .rating-value {
            color: #666666;
            font-size: 0.9rem;
        }

        /* Media Queries */
        @media (max-width: 992px) {
            .main-content { 
                margin-left: 0; 
                padding: 20px;
            }
            .sidebar { 
                width: 100%; 
                position: relative; 
                top: 0; 
                height: auto;
            }
            .doctors-container {
                grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            }
        }

        @media (max-width: 576px) {
            .page-header {
                flex-direction: column;
                align-items: flex-start;
                gap: 15px;
            }
            .search-box {
                max-width: 100%;
            }
            .doctors-container {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>

<!-- Top Navbar -->
<div class="top-navbar">
    <div class="logo">
        <i class="fas fa-heartbeat"></i>
        <span>CarePlus+</span>
    </div>
    <div class="user-info">
        <div class="user-avatar">
            <% if(userName != null && !userName.isEmpty()) { %>
                <%= userName.charAt(0) %>
            <% } else { %>
                U
            <% } %>
        </div>
        <span>Welcome, <%= userName != null ? userName : "User" %></span>
        <a href="logout" class="logout-btn">
            <i class="fas fa-sign-out-alt"></i> Logout
        </a>
    </div>
</div>

<!-- Sidebar -->
<div class="sidebar">
    <div class="sidebar-header">
        <h3><i class="fas fa-concierge-bell"></i> Our Services</h3>
    </div>
    <a href="Profile.jsp">
        <i class="fas fa-user"></i> Profile
    </a>
    <a href="ViewDoctors.jsp">
        <i class="fas fa-user-md"></i> View Doctors
    </a>
    <a href="bookAppointment.jsp" class="active">
        <i class="fas fa-calendar-check"></i> Book Appointment
    </a>
    <a href="myAppointments.jsp">
        <i class="fas fa-list-alt"></i> My Appointments
    </a>
</div>

<!-- Main Content - WHITE BACKGROUND -->
<div class="main-content">
    <div class="page-header">
        <h1>Book an Appointment with Our Doctors</h1>
        <div class="search-box">
            <input type="text" placeholder="Search doctors by name or specialty...">
            <button type="button"><i class="fas fa-search"></i></button>
        </div>
    </div>

    <% if ("success".equals(msg)) { %>
        <p class="msg">? Appointment booked successfully!</p>
    <% } else if ("failed".equals(msg)) { %>
        <p class="error">? Failed to book appointment. Try again.</p>
    <% } else if ("alreadyBooked".equals(msg)) { %>
        <p class="error">?? You have already booked this doctor on that date.</p>
    <% } %>

    <%
        Connection con = null;
        Statement st = null;
        ResultSet rs = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/careplus", "root", "Samim");
            st = con.createStatement();
            rs = st.executeQuery("SELECT DISTINCT specialization FROM doctors ORDER BY specialization");
            
            while(rs.next()){
                String specialization = rs.getString("specialization");
    %>
    <div class="category">
        <h2><i class="fas fa-stethoscope"></i> <%= specialization %> Doctors</h2>
        <div class="doctors-container">
            <%
                Statement st2 = con.createStatement();
                ResultSet rs2 = st2.executeQuery("SELECT * FROM doctors WHERE specialization='" + specialization + "' ORDER BY name");
                
                while(rs2.next()){
                    int id = rs2.getInt("id");
                    String name = rs2.getString("name");
                    String email = rs2.getString("email");
                    String phone = rs2.getString("phone");
                    
                    // Get image path from the Map, use default if not found
                    String imgPath = defaultImage;
                    if (doctorImages.containsKey(name)) {
                        imgPath = doctorImages.get(name);
                    }
            %>
            <div class="doctor-card">
                <div class="doctor-image-container">
                    <img src="<%= imgPath %>" alt="Doctor Image" class="doctor-image">
                    <div class="doctor-overlay">
                        <span class="quick-view">View Profile</span>
                    </div>
                </div>
                <div class="doctor-info">
                    <h3 class="doctor-name"><%= name %></h3>
                    <div class="doctor-specialty">
                        <i class="fas fa-stethoscope"></i> <%= specialization %>
                    </div>
                    <div class="rating">
                        <i class="fas fa-star"></i>
                        <i class="fas fa-star"></i>
                        <i class="fas fa-star"></i>
                        <i class="fas fa-star"></i>
                        <i class="fas fa-star-half-alt"></i>
                        <span class="rating-value">4.5</span>
                    </div>
                    <div class="doctor-contact">
                        <div class="contact-item">
                            <i class="fas fa-envelope"></i>
                            <span><%= email %></span>
                        </div>
                        <div class="contact-item">
                            <i class="fas fa-phone"></i>
                            <span><%= phone %></span>
                        </div>
                    </div>
                    <div class="appointment-form">
                        <form action="BookAppointmentController" method="post">
                            <input type="hidden" name="doctorId" value="<%= id %>">
                            <input type="date" name="appointmentDate" required>
                            <button type="submit">
                                <i class="fas fa-calendar-plus"></i> Book Appointment
                            </button>
                        </form>
                    </div>
                </div>
            </div>
            <%
                }
                rs2.close();
                st2.close();
            %>
        </div>
    </div>
    <%
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            // Close resources
            try {
                if (rs != null) rs.close();
                if (st != null) st.close();
                if (con != null) con.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    %>
</div>

<script>
    // Simple search functionality
    document.addEventListener('DOMContentLoaded', function() {
        const searchInput = document.querySelector('.search-box input');
        const searchButton = document.querySelector('.search-box button');
        
        if (searchInput && searchButton) {
            searchInput.addEventListener('keyup', function() {
                const searchTerm = this.value.toLowerCase();
                const doctorCards = document.querySelectorAll('.doctor-card');
                
                doctorCards.forEach(card => {
                    const doctorName = card.querySelector('.doctor-name').textContent.toLowerCase();
                    const specialty = card.querySelector('.doctor-specialty').textContent.toLowerCase();
                    
                    if (doctorName.includes(searchTerm) || specialty.includes(searchTerm)) {
                        card.style.display = 'block';
                    } else {
                        card.style.display = 'none';
                    }
                });
            });
            
            searchButton.addEventListener('click', function() {
                searchInput.dispatchEvent(new Event('keyup'));
            });
        }
        
        // Set minimum date to today for appointment booking
        const today = new Date().toISOString().split('T')[0];
        document.querySelectorAll('input[type="date"]').forEach(input => {
            input.setAttribute('min', today);
        });
        
        // Form validation
        document.querySelectorAll('.appointment-form form').forEach(form => {
            form.addEventListener('submit', function(e) {
                const dateInput = this.querySelector('input[type="date"]');
                if (!dateInput.value) {
                    e.preventDefault();
                    alert('Please select an appointment date');
                    dateInput.focus();
                    return false;
                }
                
                const selectedDate = new Date(dateInput.value);
                const today = new Date();
                today.setHours(0, 0, 0, 0);
                
                if (selectedDate < today) {
                    e.preventDefault();
                    alert('Please select a future date for your appointment');
                    dateInput.focus();
                    return false;
                }
                
                // Show loading state
                const submitButton = this.querySelector('button[type="submit"]');
                const originalText = submitButton.innerHTML;
                submitButton.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Booking...';
                submitButton.disabled = true;
                
                // Revert after 3 seconds if still on page (form submission failed)
                setTimeout(() => {
                    submitButton.innerHTML = originalText;
                    submitButton.disabled = false;
                }, 3000);
            });
        });
    });
</script>

</body>
</html>