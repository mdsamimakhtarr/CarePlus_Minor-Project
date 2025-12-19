<%@ page import="javax.servlet.http.HttpSession" %>
<%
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
        <title>User Profile - CarePlus+</title>

        <!-- Bootstrap CSS -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
        <!-- Font Awesome -->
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

            /* Profile Cards Grid */
            .profile-grid {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
                gap: 25px;
                margin-bottom: 40px;
            }

            .profile-card {
                background: #ffffff;
                border-radius: 20px;
                padding: 30px;
                border: 2px solid #e0e0e0;
                box-shadow: 0 8px 25px rgba(0, 0, 0, 0.08);
                transition: all 0.3s ease;
                position: relative;
                overflow: hidden;
            }

            .profile-card::before {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                right: 0;
                height: 4px;
                background: linear-gradient(45deg, #00ffd5, #00695c);
            }

            .profile-card:hover {
                transform: translateY(-10px);
                box-shadow: 0 15px 35px rgba(0, 255, 213, 0.15);
                border-color: #00ffd5;
            }

            .profile-card h3 {
                color: #1a535c;
                font-weight: 700;
                margin-bottom: 20px;
                display: flex;
                align-items: center;
            }

            .profile-card h3 i {
                margin-right: 12px;
                font-size: 1.5rem;
                color: #00ffd5;
            }

            .info-item {
                display: flex;
                align-items: center;
                margin-bottom: 15px;
                padding: 12px;
                background: #f8f9fa;
                border-radius: 10px;
                transition: all 0.3s ease;
                border: 1px solid #e0e0e0;
            }

            .info-item:hover {
                background: #e8f5e9;
                transform: translateX(5px);
                border-color: #00ffd5;
            }

            .info-item i {
                color: #00ffd5;
                margin-right: 12px;
                font-size: 1.2rem;
                width: 25px;
                text-align: center;
            }

            .info-item strong {
                color: #1a535c;
                margin-right: 8px;
            }

            .info-item span {
                color: #666666;
            }

            /* Quick Actions */
            .quick-actions {
                background: #ffffff;
                border-radius: 20px;
                padding: 30px;
                border: 2px solid #e0e0e0;
                box-shadow: 0 8px 25px rgba(0, 0, 0, 0.08);
                margin-bottom: 40px;
            }

            .quick-actions h3 {
                color: #1a535c;
                font-weight: 700;
                margin-bottom: 25px;
                display: flex;
                align-items: center;
            }

            .quick-actions h3 i {
                margin-right: 12px;
                color: #00ffd5;
            }

            .action-grid {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
                gap: 15px;
            }

            .action-btn {
                display: flex;
                align-items: center;
                padding: 15px 20px;
                background: #f8f9fa;
                border: 2px solid #e0e0e0;
                border-radius: 12px;
                text-decoration: none;
                color: #333333;
                transition: all 0.3s ease;
                font-weight: 500;
            }

            .action-btn:hover {
                background: #00ffd5;
                color: #1c1c1c;
                transform: translateY(-3px);
                box-shadow: 0 5px 15px rgba(0, 255, 213, 0.3);
                border-color: #00ffd5;
                text-decoration: none;
            }

            .action-btn i {
                margin-right: 10px;
                font-size: 1.2rem;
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

            /* Enhanced Chatbot */
            #chatButton {
                position: fixed;
                bottom: 30px;
                right: 30px;
                background: linear-gradient(45deg, #00ffd5, #00695c);
                border: none;
                border-radius: 50px;
                padding: 18px 25px;
                color: #1c1c1c;
                font-weight: 700;
                font-size: 16px;
                box-shadow: 0 6px 20px rgba(0, 255, 213, 0.4);
                cursor: pointer;
                z-index: 2000;
                transition: all 0.3s ease;
                display: flex;
                align-items: center;
                gap: 8px;
            }

            #chatButton:hover {
                transform: translateY(-3px) scale(1.05);
                box-shadow: 0 8px 25px rgba(0, 255, 213, 0.6);
            }

            #chatContainer {
                display: none;
                flex-direction: column;
                position: fixed;
                bottom: 100px;
                right: 30px;
                width: 380px;
                background: #ffffff;
                border-radius: 20px;
                box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);
                overflow: hidden;
                z-index: 2000;
                border: 2px solid #00ffd5;
            }

            .chat-header {
                background: linear-gradient(45deg, #00ffd5, #00695c);
                color: #1c1c1c;
                padding: 15px 20px;
                font-weight: 700;
                display: flex;
                justify-content: space-between;
                align-items: center;
                font-size: 1.1rem;
            }

            .chat-body {
                padding: 20px;
                height: 320px;
                overflow-y: auto;
                background: #f8f9fa;
            }

            .chat-footer {
                display: flex;
                border-top: 1px solid #e0e0e0;
                background: #ffffff;
            }

            .chat-footer input {
                flex: 1;
                border: none;
                padding: 15px;
                background: transparent;
                color: #333333;
                outline: none;
            }

            .chat-footer input::placeholder {
                color: #999999;
            }

            .chat-footer button {
                background: #00ffd5;
                border: none;
                padding: 15px 20px;
                cursor: pointer;
                color: #1c1c1c;
                font-weight: 600;
                transition: all 0.3s ease;
            }

            .chat-footer button:hover {
                background: #00e6c0;
            }

            .chat-message {
                margin-bottom: 12px;
                padding: 12px 16px;
                border-radius: 15px;
                max-width: 85%;
                word-wrap: break-word;
            }

            .user-message {
                background: linear-gradient(45deg, #00ffd5, #00695c);
                color: #1c1c1c;
                margin-left: auto;
                border-bottom-right-radius: 5px;
            }

            .bot-message {
                background: #ffffff;
                color: #333333;
                margin-right: auto;
                border-bottom-left-radius: 5px;
                border: 1px solid #e0e0e0;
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
                
                .profile-grid {
                    grid-template-columns: 1fr;
                }
                
                .action-grid {
                    grid-template-columns: 1fr;
                }
                
                #chatContainer {
                    width: 90%;
                    right: 5%;
                    bottom: 80px;
                }
                
                .welcome-title {
                    font-size: 2rem;
                }
                
                .welcome-section {
                    padding: 30px 20px;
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
                    <li class="active"><a href="Profile.jsp"><i class="fas fa-user-circle"></i> Profile</a></li>
                    <li><a href="UploadPrecription.jsp"><i class="fas fa-file-medical"></i> Upload Prescription</a></li>
                    <li><a href="viewPrescriptions.jsp"><i class="fas fa-file-medical-alt"></i> My Prescription</a></li>
                    <li><a href="ViewDoctors.jsp"><i class="fas fa-user-md"></i> View Doctors</a></li>
                    <li><a href="bookAppointment.jsp"><i class="fas fa-calendar-check"></i> Book Appointment</a></li>
                    <li><a href="myAppointments.jsp"><i class="fas fa-calendar-alt"></i> My Appointments</a></li>
                    <li><a href="medicine_list.jsp"><i class="fas fa-pills"></i> Order Medicine</a></li>
                       <li><a href="lab_tests.jsp"><i class="fas fa-flask"></i> Lab Test</a></li>
                    <li><a href="emergency.jsp"><i class="fas fa-ambulance"></i> Emergency Request</a></li>                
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
                    <h1 class="welcome-title">Welcome , <%= userName%>!</h1>
                    <p class="welcome-subtitle">Your health journey starts here. Manage your profile and access all healthcare services.</p>
                </div>

                <!-- Profile Information Grid -->
                <div class="profile-grid">
                    <!-- Personal Info Card -->
                    <div class="profile-card">
                        <h3><i class="fas fa-id-card"></i> Personal Information</h3>
                        <div class="info-item">
                            <i class="fas fa-user"></i>
                            <strong>Full Name:</strong> <span><%= userName%></span>
                        </div>
                        <div class="info-item">
                            <i class="fas fa-envelope"></i>
                            <strong>Email:</strong> <span><%= userEmail%></span>
                        </div>
                       
                        <div class="info-item">
                            <i class="fas fa-map-marker-alt"></i>
                            <strong>Location:</strong> <span>Bhubaneswar, Odisha</span>
                        </div>
                    </div>

                   
                    <!-- Account Details Card -->
                    <div class="profile-card">
                        <h3><i class="fas fa-shield-alt"></i> Account Details</h3>
                        <div class="info-item">
                            <i class="fas fa-user-shield"></i>
                            <strong>Member Since:</strong> <span>January 2024</span>
                        </div>
                        <div class="info-item">
                            <i class="fas fa-star"></i>
                            <strong>Account Status:</strong> <span>Active</span>
                        </div>
                        <div class="info-item">
                            <i class="fas fa-calendar-check"></i>
                            <strong>Last Login:</strong> <span>Today</span>
                        </div>
                        <div class="info-item">
                            <i class="fas fa-bell"></i>
                            <strong>Notifications:</strong> <span>Enabled</span>
                        </div>
                    </div>
                </div>

                <!-- Quick Actions Section -->
                <div class="quick-actions">
                    <h3><i class="fas fa-bolt"></i> Quick Actions</h3>
                    <div class="action-grid">
                        <a href="bookAppointment.jsp" class="action-btn">
                            <i class="fas fa-calendar-plus"></i> Book Appointment
                        </a>
                        <a href="medicine_list.jsp" class="action-btn">
                            <i class="fas fa-shopping-cart"></i> Order Medicines
                        </a>
                        <a href="UploadPrecription.jsp" class="action-btn">
                            <i class="fas fa-upload"></i> Upload Prescription
                        </a>
                        <a href="ViewDoctors.jsp" class="action-btn">
                            <i class="fas fa-user-md"></i> Find Doctors
                        </a>
                        <a href="myAppointments.jsp" class="action-btn">
                            <i class="fas fa-calendar-alt"></i> My Appointments
                        </a>
                        <a href="settings.jsp" class="action-btn">
                            <i class="fas fa-user-edit"></i> Update Profile
                        </a>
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

        <!-- Enhanced Chatbot -->
        <button id="chatButton">
            <i class="fas fa-robot"></i> Ask Me
        </button>
        <div id="chatContainer">
            <div class="chat-header">
                <i class="fas fa-robot me-2"></i>CarePlus+ Assistant
                <button id="closeChat" style="background:none; border:none; color:#1c1c1c; font-size:1.5rem;">×</button>
            </div>
            <div class="chat-body" id="chatBody">
                <div class="chat-message bot-message">
                    Hello! I'm your CarePlus+ assistant. How can I help you today?
                </div>
            </div>
            <div class="chat-footer">
                <input type="text" id="chatInput" placeholder="Type your health query..." />
                <button id="sendButton">
                    <i class="fas fa-paper-plane"></i>
                </button>
            </div>
        </div>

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

            // Enhanced Chatbot Logic
            const chatButton = document.getElementById('chatButton');
            const chatContainer = document.getElementById('chatContainer');
            const closeChat = document.getElementById('closeChat');
            const chatBody = document.getElementById('chatBody');
            const chatInput = document.getElementById('chatInput');
            const sendButton = document.getElementById('sendButton');

            chatButton.addEventListener('click', function() {
                chatContainer.style.display = chatContainer.style.display === 'flex' ? 'none' : 'flex';
                if (chatContainer.style.display === 'flex') {
                    chatInput.focus();
                }
            });

            closeChat.addEventListener('click', function() {
                chatContainer.style.display = 'none';
            });
            
            sendButton.addEventListener('click', sendMessage);
            chatInput.addEventListener('keypress', function(e) {
                if (e.key === 'Enter') sendMessage();
            });

            function sendMessage() {
                const message = chatInput.value.trim();
                if (!message) return;

                const userMsg = document.createElement('div');
                userMsg.classList.add('chat-message', 'user-message');
                userMsg.textContent = message;
                chatBody.appendChild(userMsg);

                chatInput.value = '';
                chatBody.scrollTop = chatBody.scrollHeight;

                // Simulate AI response
                setTimeout(function() {
                    const responses = [
                        "I understand your concern about " + message + ". Let me connect you with our healthcare specialists.",
                        "For " + message + ", I recommend consulting with our doctors. Would you like to book an appointment?",
                        "That's a common health query. Our medical team can provide personalized advice for " + message + ".",
                        "I've noted your question about " + message + ". Our healthcare professionals will assist you shortly."
                    ];
                    
                    const botMsg = document.createElement('div');
                    botMsg.classList.add('chat-message', 'bot-message');
                    botMsg.textContent = responses[Math.floor(Math.random() * responses.length)];
                    chatBody.appendChild(botMsg);
                    chatBody.scrollTop = chatBody.scrollHeight;
                }, 1000);
            }
        </script>
    </body>
</html>