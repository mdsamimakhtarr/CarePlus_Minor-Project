<%@ page import="java.sql.*" %>
<%@ page import="javax.servlet.http.HttpSession" %>
<%@ page import="java.util.*" %>
<%
    // Session check
    com.in.model.User user = (com.in.model.User) session.getAttribute("Session_user");
    if(user == null){
        response.sendRedirect("login.jsp");
        return;
    }
    String userName = user.getName();

    // Doctor images mapping
    HashMap doctorImages = new HashMap();
    doctorImages.put("Dr. Ananya Mehta", "https://media.istockphoto.com/photos/portrait-of-a-doctor-smiling-picture-id488117766?k=6&m=488117766&s=612x612&w=0&h=VPPSKNtLjX5_0Okl2hbW7T0ZJwfkaE4GBP5-gXRG4Tw=");
    doctorImages.put("Dr. Karan Kapoor", "https://cdn.pixabay.com/photo/2023/12/21/06/23/doctor-8461303_1280.jpg");
    doctorImages.put("Dr. Sneha Reddy", "https://static.vecteezy.com/system/resources/previews/035/681/291/non_2x/ai-generated-female-doctor-isolated-on-transparent-background-free-png.png");
    doctorImages.put("Dr. Mohit Verma", "https://cdn.pixabay.com/photo/2024/02/07/15/09/doctor-8559288_1280.png");
    doctorImages.put("Dr. Ritu Jain", "https://purepng.com/public/uploads/large/purepng.com-doctordoctorsdoctors-and-nursesclinicianmedical-practitionernotepadfemale-14215268571744ntgi.png");
    doctorImages.put("Dr. Aditya Singh", "https://thumbs.dreamstime.com/b/medical-doctor-office-portrait-cheerful-56746093.jpg");
    doctorImages.put("Dr. Priyanka Sharma", "https://i.pinimg.com/736x/c5/a3/90/c5a3904b38eb241dd03dd30889599dc4.jpg");
    doctorImages.put("Dr. Rajiv Bansal", "https://toppng.com/uploads/preview/doctor-png-115539657696wynrkvdhh.png");
    doctorImages.put("Dr. Neha Gupta", "https://tse2.mm.bing.net/th/id/OIP.TBKLgiWgQe7WVbmVpATq7wHaEo?pid=Api&P=0&h=180");
    doctorImages.put("Dr. Vikram Patil", "https://static.vecteezy.com/system/resources/previews/035/997/616/non_2x/ai-generated-young-handsome-doctor-with-stethoscope-isolated-free-photo.jpg");
    doctorImages.put("Dr. Sanya Rao", "https://png.pngtree.com/png-vector/20240528/ourlarge/pngtree-indian-doctor-woman-smiling-at-camera-png-image_12531120.png");
    doctorImages.put("Dr. Kunal Desai", "http://thumbs.dreamstime.com/z/senior-doctor-laughing-to-camera-16276713.jpg");
    doctorImages.put("Dr. Mehul Shah", "https://static.vecteezy.com/system/resources/previews/024/499/859/non_2x/doctor-image-with-transparent-background-free-ai-generative-free-png.png");
    doctorImages.put("Dr. Anjali Verma", "https://tse1.mm.bing.net/th?id=OIF.GjPGg4Cd8ZdQjWh2gbjI%2fw&pid=Api&P=0&h=180");
    doctorImages.put("Dr. Tanvi Kulkarni", "https://purepng.com/public/uploads/large/purepng.com-doctordoctorsdoctors-and-nursesclinicianmedical-practitionernotepadfemale-14215268571744ntgi.png");
    doctorImages.put("Dr. Harsh Chawla", "https://northislandurology.ca/wp-content/uploads/2020/03/Procedures_BladderCancerScreening-1024x682.jpg");
    doctorImages.put("Dr. Rajesh Kumar", "https://tse2.mm.bing.net/th/id/OIP.JnHkeXlWVgO-oRVj3O4cLAHaHa?pid=Api&P=0&h=180");
    doctorImages.put("Dr. Priya Sharma", "https://img.freepik.com/premium-photo/indian-female-doctor-indian-nurse_714173-202.jpg");
    doctorImages.put("Dr. Amit Verma", "https://img.freepik.com/premium-photo/doctor-real-photo-people-different-age-costume-gender-studio-photo-realistic-photo_1021165-1513.jpg");
    doctorImages.put("Dr. Rakesh Yadav", "https://i.pinimg.com/736x/f4/c9/ef/f4c9ef33d04a22050038e9e53eeb7d85.jpg");
    doctorImages.put("Dr. Sunita Gupta", "https://t4.ftcdn.net/jpg/03/20/74/45/360_F_320744517_TaGkT7aRlqqWdfGUuzRKDABtFEoN5CiO.jpg");
    doctorImages.put("Dr. Pallavi Nair", "https://media.istockphoto.com/id/1346711310/photo/portrait-of-smiling-female-doctor-wearing-uniform-standing.jpg?s=612x612&w=0&k=20&c=nPsBL7HwQ7y14HP6J7lcCyKl51X5pPSPGnweXHFzT9o=");
    doctorImages.put("Dr. Ravi Singh", "https://img.freepik.com/free-photo/portrait-male-doctor_23-2148480369.jpg?semt=ais_hybrid&w=740&q=80");
    doctorImages.put("Dr. Manish Agarwal", "https://cdn.pixabay.com/photo/2024/09/03/15/21/ai-generated-9019520_1280.png");
    doctorImages.put("Dr. Meera Joshi", "https://t4.ftcdn.net/jpg/04/72/16/47/360_F_472164755_Her4lvdu74u85ezegfzPEZqm09wMkkv9.jpg");
    doctorImages.put("Dr. Shweta Kapoor", "https://t3.ftcdn.net/jpg/01/14/89/28/360_F_114892812_Va0KWhvmSUOoYNEoHCAOJ8uYXzBiD8vY.jpg");
    doctorImages.put("Dr. Anil Khanna", "https://t3.ftcdn.net/jpg/02/95/51/80/360_F_295518052_aO5d9CqRhPnjlNDTRDjKLZHNftqfsxzI.jpg");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Doctors | CarePlus+</title>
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

        /* Doctor categories */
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
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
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

        .action-buttons {
            display: flex;
            gap: 10px;
            margin-top: 15px;
        }

        .book-btn {
            background: #00ffd5;
            color: #1c1c1c;
            padding: 10px 20px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 500;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 8px;
            flex: 1;
            justify-content: center;
        }

        .book-btn:hover {
            background: #00e6c0;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0, 255, 213, 0.4);
            color: #1c1c1c;
            text-decoration: none;
        }

        .no-results {
            text-align: center;
            padding: 40px;
            color: #6c757d;
            font-size: 1.1rem;
            grid-column: 1 / -1;
        }

        .no-results i {
            font-size: 3rem;
            color: #00ffd5;
            margin-bottom: 15px;
            display: block;
        }

        /* Footer */
        footer {
            background-color: #1c1c1c;
            color: white;
            padding: 30px 20px;
            text-align: center;
            margin-top: 50px;
            border-radius: 20px 20px 0 0;
        }

        footer a {
            color: #00ffd5;
            text-decoration: none;
            margin: 0 5px;
        }

        footer a:hover {
            text-decoration: underline;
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
            .action-buttons {
                flex-direction: column;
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
    <a href="ViewDoctors.jsp" class="active">
        <i class="fas fa-user-md"></i> View Doctors
    </a>
    <a href="bookAppointment.jsp">
        <i class="fas fa-calendar-check"></i> Book Appointment
    </a>
    <a href="myAppointments.jsp">
        <i class="fas fa-list-alt"></i> My Appointments
    </a>
</div>

<!-- Main Content - WHITE BACKGROUND -->
<div class="main-content">
    <div class="page-header">
        <h1>Our Medical Experts</h1>
        <div class="search-box">
            <input type="text" id="searchInput" placeholder="Search doctors by name or specialty...">
            <button type="button" id="searchButton"><i class="fas fa-search"></i></button>
        </div>
    </div>

    <div id="doctorsContent">
        <%
            Connection con = null;
            Statement st = null;
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/careplus","root","Samim");
                st = con.createStatement();

                // Get distinct specializations
                ResultSet specRs = st.executeQuery("SELECT DISTINCT specialization FROM doctors ORDER BY specialization");
                while(specRs.next()) {
                    String specialization = specRs.getString("specialization");
        %>
        <div class="category" data-specialization="<%= specialization.toLowerCase() %>">
            <h2><i class="fas fa-stethoscope"></i> <%= specialization %> Specialists</h2>
            <div class="doctors-container">
                <%
                    PreparedStatement ps = con.prepareStatement("SELECT name, email, phone FROM doctors WHERE specialization=? ORDER BY name");
                    ps.setString(1, specialization);
                    ResultSet drs = ps.executeQuery();
                    boolean hasDoctors = false;
                    
                    while(drs.next()){
                        hasDoctors = true;
                        String name = drs.getString("name");
                        String email = drs.getString("email");
                        String phone = drs.getString("phone");

                        String img = (String) doctorImages.get(name);
                        if(img == null || img.trim().isEmpty()) img = "https://images.unsplash.com/photo-1612349317150-e413f6a5b16d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NHx8ZG9jdG9yfGVufDB8fDB8fHww&auto=format&fit=crop&w=500&q=60";
                %>
                <div class="doctor-card" data-name="<%= name.toLowerCase() %>" data-specialty="<%= specialization.toLowerCase() %>">
                    <div class="doctor-image-container">
                        <img src="<%= img %>" alt="<%= name %>" class="doctor-image">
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
                        <div class="action-buttons">
                            <a href="bookAppointment.jsp" class="book-btn">
                                <i class="fas fa-calendar-plus"></i> Book Appointment
                            </a>
                        </div>
                    </div>
                </div>
                <%
                    }
                    if (!hasDoctors) {
                %>
                <div class="no-results">
                    <i class="fas fa-user-md"></i>
                    <p>No doctors found in this specialty.</p>
                </div>
                <%
                    }
                    drs.close();
                    ps.close();
                %>
            </div>
        </div>
        <%
                }
                specRs.close();
            } catch(Exception e){
        %>
        <div class="category">
            <div class="no-results">
                <i class="fas fa-exclamation-triangle"></i>
                <p>Error loading doctors: <%= e.getMessage() %></p>
            </div>
        </div>
        <%
            } finally{
                try { if(st!=null) st.close(); if(con!=null) con.close(); } catch(Exception ex){}
            }
        %>
    </div>
</div>

<footer>
    <p>© 2025 CarePlus+. All Rights Reserved.</p>
    <p>
        <a href="#"><i class="fab fa-facebook"></i> Facebook</a> | 
        <a href="#"><i class="fab fa-instagram"></i> Instagram</a> | 
        <a href="#"><i class="fab fa-twitter"></i> Twitter</a> | 
        <a href="#"><i class="fab fa-linkedin"></i> LinkedIn</a>
    </p>
</footer>

<script>
    // Search functionality
    document.addEventListener('DOMContentLoaded', function() {
        const searchInput = document.getElementById('searchInput');
        const searchButton = document.getElementById('searchButton');
        const doctorCards = document.querySelectorAll('.doctor-card');
        const categories = document.querySelectorAll('.category');

        function performSearch() {
            const searchTerm = searchInput.value.toLowerCase().trim();
            
            if (searchTerm === '') {
                // Show all doctors and categories
                categories.forEach(category => {
                    category.style.display = 'block';
                    const cards = category.querySelectorAll('.doctor-card');
                    cards.forEach(card => card.style.display = 'block');
                });
                return;
            }

            let hasVisibleResults = false;

            categories.forEach(category => {
                const categorySpecialty = category.getAttribute('data-specialization');
                const cards = category.querySelectorAll('.doctor-card');
                let categoryHasVisibleCards = false;

                cards.forEach(card => {
                    const doctorName = card.getAttribute('data-name');
                    const doctorSpecialty = card.getAttribute('data-specialty');
                    
                    if (doctorName.includes(searchTerm) || doctorSpecialty.includes(searchTerm) || categorySpecialty.includes(searchTerm)) {
                        card.style.display = 'block';
                        categoryHasVisibleCards = true;
                        hasVisibleResults = true;
                    } else {
                        card.style.display = 'none';
                    }
                });

                // Show/hide category based on whether it has visible cards
                category.style.display = categoryHasVisibleCards ? 'block' : 'none';
            });

            // Show no results message if no matches found
            const existingNoResults = document.querySelector('.global-no-results');
            if (existingNoResults) {
                existingNoResults.remove();
            }

            if (!hasVisibleResults) {
                const noResultsDiv = document.createElement('div');
                noResultsDiv.className = 'category global-no-results';
                noResultsDiv.innerHTML = `
                    <div class="no-results">
                        <i class="fas fa-search"></i>
                        <p>No doctors found matching "<strong>${searchTerm}</strong>"</p>
                        <p>Try searching with different keywords</p>
                    </div>
                `;
                document.getElementById('doctorsContent').prepend(noResultsDiv);
            }
        }

        // Event listeners
        searchInput.addEventListener('keyup', performSearch);
        searchButton.addEventListener('click', performSearch);

        // Add input event for real-time search with debounce
        let searchTimeout;
        searchInput.addEventListener('input', function() {
            clearTimeout(searchTimeout);
            searchTimeout = setTimeout(performSearch, 300);
        });

        // Clear search when Escape key is pressed
        searchInput.addEventListener('keydown', function(e) {
            if (e.key === 'Escape') {
                searchInput.value = '';
                performSearch();
            }
        });
    });
</script>

</body>
</html>