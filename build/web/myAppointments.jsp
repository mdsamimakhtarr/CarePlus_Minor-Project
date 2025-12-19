<%@ page import="java.sql.*, com.in.model.User" %>
<%
    User user = (User) session.getAttribute("Session_user");
    if(user == null){
        response.sendRedirect("login.jsp");
        return;
    }
    String userEmail = user.getEmail();
    String userName = user.getName();
    String msg = request.getParameter("msg");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Appointments | CarePlus+</title>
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

        /* Appointments Table */
        .appointments-container {
            background: #ffffff;
            border-radius: 15px;
            padding: 25px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.08);
            border: 1px solid #e0e0e0;
            margin-bottom: 30px;
        }

        .appointments-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        .appointments-table th {
            background: #f8f9fa;
            color: #2c3e50;
            padding: 15px;
            text-align: left;
            border-bottom: 2px solid #00ffd5;
            font-weight: 600;
        }

        .appointments-table td {
            padding: 15px;
            border-bottom: 1px solid #e0e0e0;
            color: #555555;
        }

        .appointments-table tr:hover {
            background: #f8f9fa;
        }

        .appointments-table tr:last-child td {
            border-bottom: none;
        }

        .status {
            font-weight: bold;
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 0.85rem;
            text-align: center;
            display: inline-block;
            min-width: 90px;
        }

        .Pending {
            background: #fff3cd;
            color: #856404;
            border: 1px solid #ffeaa7;
        }

        .Approved {
            background: #d1edff;
            color: #155724;
            border: 1px solid #b8daff;
        }

        .Rejected {
            background: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }

        .Completed {
            background: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }

        .cancel-btn {
            background: #dc3545;
            color: white;
            border: none;
            padding: 8px 16px;
            border-radius: 8px;
            cursor: pointer;
            font-weight: 500;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .cancel-btn:hover {
            background: #c82333;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(220, 53, 69, 0.3);
        }

        .cancel-btn:disabled {
            background: #6c757d;
            cursor: not-allowed;
            transform: none;
            box-shadow: none;
        }

        .book-btn {
            background: #00ffd5;
            color: #1c1c1c;
            padding: 12px 24px;
            border-radius: 10px;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }

        .book-btn:hover {
            background: #00e6c0;
            transform: translateY(-2px);
            box-shadow: 0 6px 15px rgba(0, 255, 213, 0.4);
            color: #1c1c1c;
            text-decoration: none;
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

        .no-appointments {
            text-align: center;
            padding: 40px;
            color: #6c757d;
            font-size: 1.1rem;
        }

        .no-appointments i {
            font-size: 3rem;
            color: #00ffd5;
            margin-bottom: 15px;
            display: block;
        }

        /* Action Buttons */
        .action-buttons {
            display: flex;
            gap: 10px;
            justify-content: center;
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
            .appointments-table {
                display: block;
                overflow-x: auto;
            }
        }

        @media (max-width: 768px) {
            .appointments-table th,
            .appointments-table td {
                padding: 10px 8px;
                font-size: 0.9rem;
            }
            
            .status {
                min-width: 70px;
                font-size: 0.8rem;
                padding: 4px 8px;
            }
            
            .cancel-btn {
                padding: 6px 12px;
                font-size: 0.8rem;
            }
        }

        @media (max-width: 576px) {
            .page-header {
                flex-direction: column;
                align-items: flex-start;
                gap: 15px;
            }
            
            .action-buttons {
                flex-direction: column;
                align-items: center;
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
    <a href="bookAppointment.jsp">
        <i class="fas fa-calendar-check"></i> Book Appointment
    </a>
    <a href="myAppointments.jsp" class="active">
        <i class="fas fa-list-alt"></i> My Appointments
    </a>
</div>

<!-- Main Content - WHITE BACKGROUND -->
<div class="main-content">
    <div class="page-header">
        <h1>My Appointments</h1>
        <div class="action-buttons">
            <a href="bookAppointment.jsp" class="book-btn">
                <i class="fas fa-calendar-plus"></i> Book New Appointment
            </a>
        </div>
    </div>

    <% if("cancelSuccess".equals(msg)){ %>
        <p class="msg">? Appointment cancelled successfully!</p>
    <% } else if("cancelFail".equals(msg)){ %>
        <p class="error">? Failed to cancel appointment. Try again.</p>
    <% } else if("error".equals(msg)){ %>
        <p class="error">?? Some error occurred. Please try again later.</p>
    <% } %>

    <div class="appointments-container">
        <table class="appointments-table">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Doctor</th>
                    <th>Specialization</th>
                    <th>Email</th>
                    <th>Phone</th>
                    <th>Date</th>
                    <th>Status</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <%
                    Connection con = null;
                    PreparedStatement ps = null;
                    ResultSet rs = null;
                    try{
                        Class.forName("com.mysql.cj.jdbc.Driver");
                        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/careplus","root","Samim");

                        String sql = "SELECT a.id,d.name,d.specialization,d.email,d.phone,a.appointment_date,a.status " +
                                     "FROM appointments a JOIN doctors d ON a.doctor_id=d.id WHERE a.user_email=? ORDER BY a.appointment_date DESC";
                        ps = con.prepareStatement(sql);
                        ps.setString(1, userEmail);
                        rs = ps.executeQuery();

                        boolean hasAppointments = false;
                        while(rs.next()){
                            hasAppointments = true;
                            String status = rs.getString("status");
                            boolean canCancel = "Pending".equals(status) || "Approved".equals(status);
                %>
                <tr>
                    <td><%= rs.getInt("id") %></td>
                    <td><strong><%= rs.getString("name") %></strong></td>
                    <td><%= rs.getString("specialization") %></td>
                    <td><%= rs.getString("email") %></td>
                    <td><%= rs.getString("phone") %></td>
                    <td><%= rs.getString("appointment_date") %></td>
                    <td><span class="status <%= status %>"><%= status %></span></td>
                    <td>
                        <form action="./CancelAppointmentServlet" method="post" style="margin:0;display:inline;">
                            <input type="hidden" name="appointmentId" value="<%= rs.getInt("id") %>">
                            <button type="submit" class="cancel-btn" <%= !canCancel ? "disabled" : "" %>>
                                <i class="fas fa-times"></i> Cancel
                            </button>
                        </form>
                    </td>
                </tr>
                <%
                        }
                        if(!hasAppointments){
                %>
                <tr>
                    <td colspan="8">
                        <div class="no-appointments">
                            <i class="fas fa-calendar-times"></i>
                            <p>You have no appointments yet.</p>
                            <p>Book your first appointment to get started!</p>
                        </div>
                    </td>
                </tr>
                <%
                        }
                    }catch(Exception e){
                %>
                <tr>
                    <td colspan="8" style="color: #dc3545; text-align: center; padding: 20px;">
                        <i class="fas fa-exclamation-triangle"></i> Error: <%= e.getMessage() %>
                    </td>
                </tr>
                <%
                    }finally{
                        if(rs!=null) rs.close();
                        if(ps!=null) ps.close();
                        if(con!=null) con.close();
                    }
                %>
            </tbody>
        </table>
    </div>
</div>

<script>
    // Add confirmation for cancellation
    document.addEventListener('DOMContentLoaded', function() {
        const cancelForms = document.querySelectorAll('form[action="./CancelAppointmentServlet"]');
        
        cancelForms.forEach(form => {
            form.addEventListener('submit', function(e) {
                const button = this.querySelector('.cancel-btn');
                if (!button.disabled) {
                    if (!confirm('Are you sure you want to cancel this appointment?')) {
                        e.preventDefault();
                    } else {
                        // Show loading state
                        const originalText = button.innerHTML;
                        button.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Cancelling...';
                        button.disabled = true;
                        
                        // Revert after 5 seconds if still on page (form submission failed)
                        setTimeout(() => {
                            button.innerHTML = originalText;
                            button.disabled = false;
                        }, 5000);
                    }
                }
            });
        });
    });
</script>

</body>
</html>