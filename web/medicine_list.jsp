<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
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
    <title>Medicine Store | CarePlus+</title>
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

        /* Medicine Cards */
        .medicines-container {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 25px;
            margin-top: 20px;
        }

        .medicine-card {
            background: #ffffff;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
            transition: all 0.4s ease;
            position: relative;
            border: 1px solid #e0e0e0;
        }

        .medicine-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 12px 25px rgba(0, 255, 213, 0.2);
            border-color: #00ffd5;
        }

        .medicine-image {
            width: 100%;
            height: 200px;
            object-fit: cover;
        }

        .medicine-image-container {
            position: relative;
            overflow: hidden;
        }

        .medicine-overlay {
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

        .medicine-card:hover .medicine-overlay {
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

        .medicine-info {
            padding: 20px;
        }

        .medicine-name {
            font-size: 1.3rem;
            font-weight: 600;
            margin-bottom: 5px;
            color: #2c3e50;
        }

        .medicine-description {
            color: #666666;
            font-size: 0.9rem;
            margin-bottom: 10px;
            line-height: 1.4;
        }

        .medicine-price {
            color: #00ffd5;
            font-weight: 600;
            font-size: 1.2rem;
            margin-bottom: 5px;
        }

        .medicine-stock {
            color: #666666;
            font-size: 0.9rem;
            margin-bottom: 15px;
        }

        .stock-low {
            color: #ff6b6b;
            font-weight: 500;
        }

        .stock-available {
            color: #28a745;
            font-weight: 500;
        }

        .order-btn {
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

        .order-btn:hover {
            background: #00e6c0;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0, 255, 213, 0.4);
        }

        .order-btn:disabled {
            background: #6c757d;
            cursor: not-allowed;
            transform: none;
            box-shadow: none;
        }

        /* Filter Section */
        .filter-section {
            background: #ffffff;
            border-radius: 15px;
            padding: 20px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.08);
            border: 1px solid #e0e0e0;
            margin-bottom: 30px;
        }

        .filter-title {
            color: #2c3e50;
            font-weight: 600;
            margin-bottom: 15px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .filter-options {
            display: flex;
            gap: 15px;
            flex-wrap: wrap;
        }

        .filter-btn {
            background: #f8f9fa;
            border: 1px solid #e0e0e0;
            padding: 8px 16px;
            border-radius: 20px;
            cursor: pointer;
            transition: all 0.3s ease;
            font-size: 0.9rem;
        }

        .filter-btn:hover, .filter-btn.active {
            background: #00ffd5;
            color: #1c1c1c;
            border-color: #00ffd5;
        }

        /* No Results */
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

        /* Modal */
        .modal-bg {
            display: none;
            position: fixed;
            z-index: 9999;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.6);
            backdrop-filter: blur(4px);
            animation: fadeIn 0.3s ease;
        }

        .modal-content-custom {
            background: linear-gradient(135deg, #ffffff, #e0f7fa);
            margin: 80px auto;
            padding: 30px 25px;
            border-radius: 20px;
            width: 450px;
            max-width: 95%;
            position: relative;
            box-shadow: 0 15px 40px rgba(0,0,0,0.3);
            transform: scale(0.8);
            animation: scaleIn 0.3s forwards;
        }

        .close-btn {
            position: absolute;
            top: 15px;
            right: 20px;
            font-size: 28px;
            font-weight: bold;
            color: #ff5252;
            cursor: pointer;
            transition: 0.3s;
        }

        .close-btn:hover {
            color: #d32f2f;
        }

        .modal-title {
            text-align: center;
            font-size: 22px;
            font-weight: 700;
            color: #00897B;
            margin-bottom: 20px;
            text-transform: uppercase;
        }

        .medicine-name-modal {
            font-weight: bold;
            font-size: 18px;
            color: #00695c;
            text-align: center;
            margin-bottom: 15px;
        }

        .form-group {
            margin-bottom: 15px;
            position: relative;
        }

        .form-icon i {
            position: absolute;
            left: 12px;
            top: 50%;
            transform: translateY(-50%);
            color: #00897B;
            font-size: 18px;
        }

        .form-icon input, .form-icon select {
            width: 100%;
            padding: 10px 12px 10px 40px;
            border-radius: 12px;
            border: 1px solid #b2dfdb;
            outline: none;
            transition: 0.3s;
            font-size: 14px;
        }

        .form-icon input:focus, .form-icon select:focus {
            border-color: #00897B;
            box-shadow: 0 0 8px rgba(0,137,123,0.3);
        }

        .btn-submit {
            width: 100%;
            padding: 12px;
            background: linear-gradient(45deg, #00bfa5, #00897B);
            color: white;
            font-size: 16px;
            font-weight: bold;
            border: none;
            border-radius: 25px;
            cursor: pointer;
            transition: 0.3s;
        }

        .btn-submit:hover {
            background: linear-gradient(45deg, #00897B, #004D40);
            transform: translateY(-2px);
        }

        @keyframes fadeIn {
            from { opacity: 0; } to { opacity: 1; }
        }

        @keyframes scaleIn {
            from { transform: scale(0.8); opacity:0; } 
            to { transform: scale(1); opacity:1; }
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
            .medicines-container {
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
            .medicines-container {
                grid-template-columns: 1fr;
            }
            .filter-options {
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
    <a href="ViewDoctors.jsp">
        <i class="fas fa-user-md"></i> View Doctors
    </a>
    <a href="bookAppointment.jsp">
        <i class="fas fa-calendar-check"></i> Book Appointment
    </a>
    <a href="myAppointments.jsp">
        <i class="fas fa-list-alt"></i> My Appointments
    </a>
    <a href="medicine_list.jsp" class="active">
        <i class="fas fa-pills"></i> Medicine Store
    </a>
    <a href="my_orders.jsp">
        <i class="fas fa-shopping-cart"></i> My Orders
    </a>
</div>

<!-- Main Content - WHITE BACKGROUND -->
<div class="main-content">
    <div class="page-header">
        <h1>CarePlus Medicine Store</h1>
        <div class="search-box">
            <input type="text" id="searchInput" placeholder="Search medicines by name...">
            <button type="button" id="searchButton"><i class="fas fa-search"></i></button>
        </div>
    </div>

    <!-- Filter Section -->
    <div class="filter-section">
        <h4 class="filter-title"><i class="fas fa-filter"></i> Filter Medicines</h4>
        <div class="filter-options">
            <button class="filter-btn active" data-filter="all">All Medicines</button>
            <button class="filter-btn" data-filter="in-stock">In Stock</button>
            <button class="filter-btn" data-filter="low-stock">Low Stock</button>
            <button class="filter-btn" data-filter="price-low">Price: Low to High</button>
            <button class="filter-btn" data-filter="price-high">Price: High to Low</button>
        </div>
    </div>

    <div class="medicines-container" id="medicinesContainer">
        <%
            String DB_URL = "jdbc:mysql://localhost:3306/careplus";
            String DB_USER = "root";
            String DB_PASS = "Samim";

            List<Map<String, String>> medicines = new ArrayList<Map<String, String>>();

            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
                Statement stmt = con.createStatement();
                ResultSet rs = stmt.executeQuery("SELECT * FROM medicines ORDER BY name");

                while (rs.next()) {
                    Map<String, String> med = new HashMap<String, String>();

                    med.put("id", String.valueOf(rs.getInt("id")));
                    med.put("name", rs.getString("name"));
                    med.put("description", rs.getString("description"));
                    med.put("price", String.valueOf(rs.getDouble("price")));
                    med.put("stock", String.valueOf(rs.getInt("stock")));
                    medicines.add(med);
                }
                rs.close();
                stmt.close();
                con.close();
            } catch (Exception e) {
                out.println(e.getMessage());
            }

            Map<String, String> imageMap = new HashMap<String, String>();

            imageMap.put("Paracetamol", "https://media.istockphoto.com/id/1022216070/photo/packet-of-generic-paracetamol-tablets.jpg?s=612x612&w=0&k=20&c=h1RhnmC6DyHs6C3cFX_9dLHHzX-QKb8jhm_oc1Fcsug=");
            imageMap.put("Aciloc 150", "https://5.imimg.com/data5/SELLER/Default/2021/1/JL/RS/SX/4656281/aciloc-150mg-500x500.jpg");
            imageMap.put("Dabur Chyawanprash", "https://i.makeup.ae/v/vk/vky4cifcst0q.jpg");
            imageMap.put("Amoxicillin", "https://media.istockphoto.com/id/1328049157/photo/amoxicillin-capsules.jpg?s=612x612&w=0&k=20&c=Zk4v7Q7Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q=");
            imageMap.put("Vitamin C", "https://media.istockphoto.com/id/1328049157/photo/vitamin-c-tablets.jpg?s=612x612&w=0&k=20&c=Zk4v7Q7Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q=");
            imageMap.put("Metformin", "https://media.istockphoto.com/id/1328049157/photo/metformin-tablets.jpg?s=612x612&w=0&k=20&c=Zk4v7Q7Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q=");
            imageMap.put("Atorvastatin", "https://media.istockphoto.com/id/1328049157/photo/atorvastatin-tablets.jpg?s=612x612&w=0&k=20&c=Zk4v7Q7Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q=");
            imageMap.put("Omeprazole", "https://media.istockphoto.com/id/1328049157/photo/omeprazole-capsules.jpg?s=612x612&w=0&k=20&c=Zk4v7Q7Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q=");
            imageMap.put("Losartan", "https://media.istockphoto.com/id/1328049157/photo/losartan-tablets.jpg?s=612x612&w=0&k=20&c=Zk4v7Q7Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q=");
            imageMap.put("Levothyroxine", "https://media.istockphoto.com/id/1328049157/photo/levothyroxine-tablets.jpg?s=612x612&w=0&k=20&c=Zk4v7Q7Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q9Q=");

            String defaultImage = "https://upload.wikimedia.org/wikipedia/commons/0/0b/Medicine_capsules.jpg";

            for (Map<String, String> m : medicines) {
                String medName = m.get("name");
                String imgUrl = imageMap.containsKey(medName) ? imageMap.get(medName) : defaultImage;
                int stock = Integer.parseInt(m.get("stock"));
                String stockClass = stock < 10 ? "stock-low" : "stock-available";
                String stockText = stock < 10 ? "Low Stock" : "In Stock";
        %>
        <div class="medicine-card" data-name="<%=medName.toLowerCase()%>" data-stock="<%=stock%>" data-price="<%=m.get("price")%>">
            <div class="medicine-image-container">
                <img src="<%=imgUrl%>" alt="<%=medName%>" class="medicine-image">
                <div class="medicine-overlay">
                    <span class="quick-view">Quick View</span>
                </div>
            </div>
            <div class="medicine-info">
                <h3 class="medicine-name"><%=medName%></h3>
                <p class="medicine-description"><%=m.get("description")%></p>
                <p class="medicine-price">?<%=m.get("price")%></p>
                <p class="medicine-stock <%=stockClass%>">
                    
                    <%=stockText%> (<%=stock%> available)
                </p>
                <button class="order-btn" 
                        data-id="<%=m.get("id")%>" 
                        data-name="<%=medName%>" 
                        data-stock="<%=stock%>"
                        <%= stock == 0 ? "disabled" : "" %>>
                    <i class="fas fa-shopping-cart"></i>
                    <%= stock == 0 ? "Out of Stock" : "Order Now" %>
                </button>
            </div>
        </div>
        <% } %>
    </div>
</div>

<!-- Order Modal -->
<div class="modal-bg" id="orderModal">
    <div class="modal-content-custom">
        <span class="close-btn" id="closeModal">&times;</span>
        <h4 class="modal-title">Place Your Order</h4>
        <form action="OrderServlet" method="post" class="order-form">
            <input type="hidden" name="medicine_id" id="modalMedicineId">
            <p id="medicineName" class="medicine-name-modal"></p>

            <div class="form-group form-icon">
                <i class="fas fa-user"></i>
                <input type="text" name="patient_name" placeholder="Patient Name" required>
            </div>

            <div class="form-group form-icon">
                <i class="fas fa-calendar"></i>
                <input type="number" name="patient_age" placeholder="Patient Age" min="1" required>
            </div>

            <div class="form-group form-icon">
                <i class="fas fa-capsules"></i>
                <input type="number" name="quantity" placeholder="Quantity" min="1" id="modalQuantity" required>
                <small id="stockInfo" style="display: block; margin-top: 5px; color: #666; font-size: 12px;"></small>
            </div>

            <div class="form-group form-icon">
                <i class="fas fa-truck"></i>
                <select name="delivery_type" required>
                    <option value="Home Delivery">Home Delivery</option>
                    <option value="Pickup">Pickup</option>
                </select>
            </div>

            <div class="form-group form-icon">
                <i class="fas fa-credit-card"></i>
                <select name="payment_mode" required>
                    <option value="Cash on Delivery">Cash on Delivery</option>
                    <option value="Online Payment">Online Payment</option>
                </select>
            </div>

            <div class="form-group form-icon">
                <i class="fas fa-map-marker-alt"></i>
                <input type="text" name="address" placeholder="Address" required>
            </div>

            <div class="form-group form-icon">
                <i class="fas fa-home"></i>
                <input type="text" name="house_no" placeholder="House No" required>
            </div>

            <div class="form-group form-icon">
                <i class="fas fa-map-pin"></i>
                <input type="text" name="pincode" placeholder="Pincode" required>
            </div>

            <button type="submit" class="btn-submit">
                <i class="fas fa-paper-plane"></i> Submit Order
            </button>
        </form>
    </div>
</div>

<script>
    // Search functionality
    document.addEventListener('DOMContentLoaded', function() {
        const searchInput = document.getElementById('searchInput');
        const searchButton = document.getElementById('searchButton');
        const medicineCards = document.querySelectorAll('.medicine-card');
        const filterButtons = document.querySelectorAll('.filter-btn');
        const medicinesContainer = document.getElementById('medicinesContainer');

        // Search function
        function performSearch() {
            const searchTerm = searchInput.value.toLowerCase().trim();
            let hasVisibleResults = false;

            medicineCards.forEach(card => {
                const medicineName = card.getAttribute('data-name');
                
                if (medicineName.includes(searchTerm)) {
                    card.style.display = 'block';
                    hasVisibleResults = true;
                } else {
                    card.style.display = 'none';
                }
            });

            // Show no results message if no matches found
            const existingNoResults = document.querySelector('.global-no-results');
            if (existingNoResults) {
                existingNoResults.remove();
            }

            if (!hasVisibleResults) {
                const noResultsDiv = document.createElement('div');
                noResultsDiv.className = 'no-results global-no-results';
                noResultsDiv.innerHTML = `
                    <i class="fas fa-search"></i>
                    <p>No medicines found matching "<strong>${searchTerm}</strong>"</p>
                    <p>Try searching with different keywords</p>
                `;
                medicinesContainer.appendChild(noResultsDiv);
            }
        }

        // Filter functionality
        function applyFilter(filterType) {
            const cards = Array.from(medicineCards);
            
            switch(filterType) {
                case 'all':
                    cards.forEach(card => card.style.display = 'block');
                    break;
                    
                case 'in-stock':
                    cards.forEach(card => {
                        const stock = parseInt(card.getAttribute('data-stock'));
                        card.style.display = stock > 0 ? 'block' : 'none';
                    });
                    break;
                    
                case 'low-stock':
                    cards.forEach(card => {
                        const stock = parseInt(card.getAttribute('data-stock'));
                        card.style.display = stock > 0 && stock < 10 ? 'block' : 'none';
                    });
                    break;
                    
                case 'price-low':
                    cards.sort((a, b) => {
                        return parseFloat(a.getAttribute('data-price')) - parseFloat(b.getAttribute('data-price'));
                    }).forEach(card => {
                        card.style.display = 'block';
                        medicinesContainer.appendChild(card);
                    });
                    break;
                    
                case 'price-high':
                    cards.sort((a, b) => {
                        return parseFloat(b.getAttribute('data-price')) - parseFloat(a.getAttribute('data-price'));
                    }).forEach(card => {
                        card.style.display = 'block';
                        medicinesContainer.appendChild(card);
                    });
                    break;
            }
        }

        // Event listeners
        searchInput.addEventListener('keyup', performSearch);
        searchButton.addEventListener('click', performSearch);

        filterButtons.forEach(btn => {
            btn.addEventListener('click', function() {
                filterButtons.forEach(b => b.classList.remove('active'));
                this.classList.add('active');
                applyFilter(this.getAttribute('data-filter'));
            });
        });

        // Modal functionality
        const modal = document.getElementById('orderModal');
        const closeBtn = document.getElementById('closeModal');
        const orderButtons = document.querySelectorAll('.order-btn:not(:disabled)');

        orderButtons.forEach(function(btn) {
            btn.addEventListener('click', function() {
                modal.style.display = 'block';
                document.getElementById('modalMedicineId').value = btn.dataset.id;
                document.getElementById('medicineName').innerText = "Medicine: " + btn.dataset.name;
                document.getElementById('modalQuantity').max = btn.dataset.stock;
                document.getElementById('modalQuantity').value = 1;
                document.getElementById('stockInfo').innerText = `Maximum ${btn.dataset.stock} units available`;
            });
        });

        closeBtn.onclick = function() {
            modal.style.display = 'none';
        }

        window.onclick = function(event) {
            if (event.target == modal) {
                modal.style.display = 'none';
            }
        }

        // Quantity validation
        const quantityInput = document.getElementById('modalQuantity');
        if (quantityInput) {
            quantityInput.addEventListener('input', function() {
                const maxStock = parseInt(this.max);
                const currentValue = parseInt(this.value);
                const stockInfo = document.getElementById('stockInfo');
                
                if (currentValue > maxStock) {
                    this.value = maxStock;
                    stockInfo.innerHTML = `<span style="color: #ff6b6b;">Maximum ${maxStock} units available</span>`;
                } else if (currentValue <= 0) {
                    this.value = 1;
                } else {
                    stockInfo.innerText = `Maximum ${maxStock} units available`;
                }
            });
        }
    });
</script>

</body>
</html>