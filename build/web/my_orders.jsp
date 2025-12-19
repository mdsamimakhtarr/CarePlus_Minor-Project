<%@ page import="java.sql.*" %>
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
        <title>My Orders - CarePlus+</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        <link rel="stylesheet" href="https://unpkg.com/leaflet/dist/leaflet.css" />
        <style>
            body { font-family: Arial, sans-serif; margin:0; background:#f4f4f4; }
            .navbar-custom { background:#1c1c1c; color:white; padding:15px 20px; display:flex; justify-content:space-between; align-items:center; position:fixed; width:100%; top:0; z-index:1000; }
            .navbar-custom a { color:white; text-decoration:none; margin-right:20px; }
            .navbar-custom a:hover { color:#00ffd5; }
            .btn-logout { background:#00ffd5; color:#1c1c1c; border:none; border-radius:10px; padding:5px 15px; font-weight:600; transition:0.3s; }
            .btn-logout:hover { background:#00e0c0; }
            .sidebar { position:fixed; top:0; left:0; width:220px; height:100%; background:#1c1c1c; padding-top:70px; display:flex; flex-direction:column; }
            .sidebar a { padding:15px 20px; text-decoration:none; color:white; display:block; }
            .sidebar a:hover { background:#00ffd5; color:#1c1c1c; border-radius:5px; }
            .main-content { margin-left:240px; padding:30px; margin-top:70px; }
            .table { background:white; border-radius:10px; overflow:hidden; box-shadow:0 4px 10px rgba(0,0,0,0.1); }
            .table th, .table td { text-align:center; vertical-align:middle; padding:15px; }
            .table th { background:#00897B; color:white; }
            .table-success td { background:#E8F5E9; font-weight:bold; }
            /* Updated Color Scheme as Requested */
            .status-pending { color: orange; font-weight:bold; }       /* Pending = Orange */
            .status-approved { color: green; font-weight:bold; }      /* Approved = Green */
            .status-rejected { color: red; font-weight:bold; }        /* Rejected = Red */
            .status-icon { margin-right: 5px; }
            #map { width:100%; height:400px; margin-top:30px; border-radius:10px; box-shadow:0 4px 10px rgba(0,0,0,0.1); }
            footer { text-align:center; padding:15px; background:#1c1c1c; color:white; margin-top:30px; }
            .order-card { background: white; border-radius: 10px; padding: 20px; margin-bottom: 20px; box-shadow: 0 4px 10px rgba(0,0,0,0.1); }
            .badge-status { padding: 5px 10px; border-radius: 15px; font-size: 12px; font-weight: bold; }
            .badge-pending { background-color: #fff3cd; color: orange; border: 1px solid orange; }
            .badge-approved { background-color: #d1edff; color: green; border: 1px solid green; }
            .badge-rejected { background-color: #f8d7da; color: red; border: 1px solid red; }
        </style>
    </head>
    <body>

        <!-- Navbar -->
        <nav class="navbar-custom">
            <div>
                <a href="dashboard.jsp"><i class="fas fa-home"></i> Home</a>
                <a href="medicine_list.jsp"><i class="fas fa-pills"></i> Medicines</a>
                <a href="my_orders.jsp"><i class="fas fa-shopping-cart"></i> My Orders</a>
            </div>
            <div>
                <span style="margin-right:15px;">Hello, <%= userName%></span>
                <form action="AdminLogout" method="post" style="display:inline;">
                    <button type="submit" class="btn-logout">
                        <i class="fas fa-sign-out-alt"></i> Logout
                    </button>
                </form>
            </div>
        </nav>

        <!-- Sidebar -->
        <div class="sidebar">
            <a href="Profile.jsp"><i class="fas fa-user"></i> Profile</a>
            <a href="medicine_list.jsp"><i class="fas fa-pills"></i> Medicines</a>
            <a href="my_orders.jsp"><i class="fas fa-shopping-cart"></i> My Orders</a>
            <a href="settings.jsp"><i class="fas fa-cog"></i> Change Password</a>
        </div>

        <!-- Main Content -->
        <div class="main-content">
            <h2 class="text-center mb-4 text-dark"><i class="fas fa-shopping-cart me-2"></i>My Orders</h2>

            <%
                String DB_URL = "jdbc:mysql://localhost:3306/careplus";
                String DB_USER = "root";
                String DB_PASS = "Samim";
                double grandTotal = 0;
                int totalOrders = 0;
                int pendingOrders = 0;
                int approvedOrders = 0;
                int rejectedOrders = 0;

                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    Connection con = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
                    
                    // Get orders for table
                    PreparedStatement pst = con.prepareStatement(
                            "SELECT m.name AS medicine_name, m.price AS price, o.quantity, o.status, o.order_date, o.id "
                            + "FROM orders o JOIN medicines m ON o.medicine_id = m.id "
                            + "WHERE o.user_email = ? ORDER BY o.id DESC"
                    );
                    pst.setString(1, userEmail);
                    ResultSet rs = pst.executeQuery();
            %>

            <!-- Order Statistics -->
            <div class="row mb-4">
                <div class="col-md-3">
                    <div class="order-card text-center">
                        <i class="fas fa-clipboard-list fa-2x text-primary"></i>
                        <h4 class="mt-2"><%= totalOrders %></h4>
                        <p class="text-muted">Total Orders</p>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="order-card text-center">
                        <i class="fas fa-clock fa-2x" style="color: orange;"></i>
                        <h4 class="mt-2"><%= pendingOrders %></h4>
                        <p class="text-muted" style="color: orange;">Pending</p>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="order-card text-center">
                        <i class="fas fa-check-circle fa-2x" style="color: green;"></i>
                        <h4 class="mt-2"><%= approvedOrders %></h4>
                        <p class="text-muted" style="color: green;">Approved</p>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="order-card text-center">
                        <i class="fas fa-times-circle fa-2x" style="color: red;"></i>
                        <h4 class="mt-2"><%= rejectedOrders %></h4>
                        <p class="text-muted" style="color: red;">Rejected</p>
                    </div>
                </div>
            </div>

            <table class="table table-bordered">
                <thead>
                    <tr>
                        <th>Order ID</th>
                        <th>Medicine</th>
                        <th>Quantity</th>
                        <th>Price/unit (Rs)</th>
                        <th>Total (Rs)</th>
                        <th>Order Date</th>
                        <th>Status</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        while (rs.next()) {
                            double price = rs.getDouble("price");
                            int qty = rs.getInt("quantity");
                            double total = price * qty;
                            grandTotal += total;
                            String status = rs.getString("status");
                            String statusClass = "";
                            String statusIcon = "";
                            String badgeClass = "";
                            
                            if (status.equalsIgnoreCase("Approved")) {
                                statusClass = "status-approved";
                                statusIcon = "fa-check-circle";
                                badgeClass = "badge-approved";
                            } else if (status.equalsIgnoreCase("Rejected")) {
                                statusClass = "status-rejected";
                                statusIcon = "fa-times-circle";
                                badgeClass = "badge-rejected";
                            } else {
                                statusClass = "status-pending";
                                statusIcon = "fa-clock";
                                badgeClass = "badge-pending";
                            }
                            
                            // Update statistics
                            totalOrders++;
                            if (status.equalsIgnoreCase("Pending")) pendingOrders++;
                            else if (status.equalsIgnoreCase("Approved")) approvedOrders++;
                            else if (status.equalsIgnoreCase("Rejected")) rejectedOrders++;
                    %>
                    <tr>
                        <td>#<%= rs.getInt("id") %></td>
                        <td><i class="fas fa-pills me-2 text-primary"></i><%= rs.getString("medicine_name")%></td>
                        <td><%= qty%></td>
                        <td>Rs <%= String.format("%.2f", price) %></td>
                        <td>Rs <%= String.format("%.2f", total) %></td>
                        <td><%= rs.getDate("order_date") %></td>
                        <td class="<%=statusClass%>">
                            <span class="badge-status <%=badgeClass%>">
                                <i class="fas <%=statusIcon%> status-icon"></i><%= status%>
                            </span>
                        </td>
                    </tr>
                    <% } %>
                    <tr class="table-success">
                        <td colspan="6" class="text-end"><strong>Grand Total:</strong></td>
                        <td><strong>Rs <%= String.format("%.2f", grandTotal) %></strong></td>
                    </tr>
                </tbody>
            </table>

            <!-- Map Section -->
            <div class="mt-5">
                <h4 class="mb-3"><i class="fas fa-map-marker-alt me-2"></i>Delivery Tracking</h4>
                <div id="map"></div>
            </div>

            <%
                    rs.close();
                    pst.close();
                    con.close();
                } catch (Exception e) {
                    out.println("<div class='alert alert-danger'><i class='fas fa-exclamation-triangle me-2'></i>" + e.getMessage() + "</div>");
                }
            %>
        </div>

        <!-- Footer -->
        <footer>
            <i class="fas fa-heart text-danger me-2"></i>&copy; 2025 CarePlus+. All rights reserved.
        </footer>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
        <script src="https://unpkg.com/leaflet/dist/leaflet.js"></script>
        <script>
            // Initialize map
            var map = L.map('map').setView([20.5937, 78.9629], 5);
            L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
                maxZoom: 19,
                attribution: '© OpenStreetMap'
            }).addTo(map);

            // Get user location
            if (navigator.geolocation) {
                navigator.geolocation.getCurrentPosition(function (pos) {
                    var lat = pos.coords.latitude;
                    var lng = pos.coords.longitude;
                    L.marker([lat, lng])
                        .addTo(map)
                        .bindPopup("<i class='fas fa-map-marker-alt text-danger'></i> Your Location")
                        .openPopup();
                    map.setView([lat, lng], 12);
                }, function(error) {
                    console.log("Geolocation error: ", error);
                    // Default to India view if location access denied
                    L.marker([20.5937, 78.9629])
                        .addTo(map)
                        .bindPopup("<i class='fas fa-map-marker-alt text-primary'></i> CarePlus+ Headquarters")
                        .openPopup();
                });
            }
        </script>

    </body>
</html>