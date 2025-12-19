

import java.io.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.sql.*;

@WebServlet("/BookLabTestServlet")
public class BookLabTestServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Get current session and user
        HttpSession session = request.getSession(false);
        com.in.model.User user = (com.in.model.User) session.getAttribute("Session_user");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String userEmail = user.getEmail();
        int testId = Integer.parseInt(request.getParameter("test_id"));

        try {
            // Load driver and connect
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/careplus", "root", "Samim");

            // Insert booking with default status = 'Pending'
            String sql = "INSERT INTO lab_bookings (user_email, test_id, status, booking_date) VALUES (?, ?, 'Pending', NOW())";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, userEmail);
            ps.setInt(2, testId);

            int result = ps.executeUpdate();

            con.close();

            if (result > 0) {
                response.sendRedirect("lab_tests.jsp?msg=success");
            } else {
                response.sendRedirect("lab_tests.jsp?msg=failed");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("lab_tests.jsp?msg=error");
        }
    }
}
