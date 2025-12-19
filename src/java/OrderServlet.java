import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/OrderServlet")
public class OrderServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        com.in.model.User user = (com.in.model.User) session.getAttribute("Session_user");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int medicineId = Integer.parseInt(request.getParameter("medicine_id"));
        String patientName = request.getParameter("patient_name");
        int patientAge = Integer.parseInt(request.getParameter("patient_age"));
        int quantity = Integer.parseInt(request.getParameter("quantity"));
        String deliveryType = request.getParameter("delivery_type");
        String paymentMode = request.getParameter("payment_mode");
        String address = request.getParameter("address");
        String houseNo = request.getParameter("house_no");
        String pincode = request.getParameter("pincode");

        String DB_URL = "jdbc:mysql://localhost:3306/careplus";
        String DB_USER = "root";
        String DB_PASS = "Samim";

        Connection con = null;
        PreparedStatement ps = null;
        PreparedStatement psStock = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);

            // Insert order
            String sql = "INSERT INTO orders (user_email, medicine_id, patient_name, patient_age, quantity, delivery_type, payment_mode, address, house_no, pincode, status, order_date) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 'Pending', NOW())";
            ps = con.prepareStatement(sql);
            ps.setString(1, user.getEmail());
            ps.setInt(2, medicineId);
            ps.setString(3, patientName);
            ps.setInt(4, patientAge);
            ps.setInt(5, quantity);
            ps.setString(6, deliveryType);
            ps.setString(7, paymentMode);
            ps.setString(8, address);
            ps.setString(9, houseNo);
            ps.setString(10, pincode);

            int i = ps.executeUpdate();

            if (i > 0) {
                // Update stock
                String stockSql = "UPDATE medicines SET stock = stock - ? WHERE id = ?";
                psStock = con.prepareStatement(stockSql);
                psStock.setInt(1, quantity);
                psStock.setInt(2, medicineId);
                psStock.executeUpdate();

                session.setAttribute("orderSuccess", "Your order has been placed successfully!");
            }

            response.sendRedirect("my_orders.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("orderError", "Error placing order: " + e.getMessage());
            response.sendRedirect("medicine_list.jsp");
        } finally {
            try { if(ps!=null) ps.close(); if(psStock!=null) psStock.close(); if(con!=null) con.close(); } catch(Exception ex) {}
        }
    }
}
