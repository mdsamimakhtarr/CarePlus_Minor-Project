
import java.io.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.sql.*;

@WebServlet("/AdminLabServlet")
public class AdminLabServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        String bookingId = request.getParameter("booking_id");

        Connection con = null;
        PreparedStatement ps = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/careplus", "root", "Samim");

            if ("approve".equalsIgnoreCase(action)) {
                // ✅ Update status to Approved
                String sql = "UPDATE lab_bookings SET status = 'Approved' WHERE id = ?";
                ps = con.prepareStatement(sql);
                ps.setInt(1, Integer.parseInt(bookingId));
                ps.executeUpdate();

            } else if ("reject".equalsIgnoreCase(action)) {
                // ✅ Update status to Rejected
                String sql = "UPDATE lab_bookings SET status = 'Rejected' WHERE id = ?";
                ps = con.prepareStatement(sql);
                ps.setInt(1, Integer.parseInt(bookingId));
                ps.executeUpdate();
            }

            response.sendRedirect("admin_lab.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admin_lab.jsp?msg=error");
        } finally {
            try {
                if (ps != null) ps.close();
                if (con != null) con.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }
}
