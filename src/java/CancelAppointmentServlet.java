import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.in.model.User;

@WebServlet("/CancelAppointmentServlet")
public class CancelAppointmentServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // ✅ Check if user is logged in
        HttpSession session = request.getSession(false);
        if (session == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("Session_user");
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String userEmail = user.getEmail();
        String appointmentIdStr = request.getParameter("appointmentId");

        if (appointmentIdStr == null || appointmentIdStr.isEmpty()) {
            response.sendRedirect("myAppointments.jsp?msg=error");
            return;
        }

        Connection con = null;
        PreparedStatement ps = null;

        try {
            int appointmentId = Integer.parseInt(appointmentIdStr);

            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/careplus", "root", "Samim");

            // ✅ Delete only if this appointment belongs to the logged-in user
            String sql = "DELETE FROM appointments WHERE id=? AND user_email=?";
            ps = con.prepareStatement(sql);
            ps.setInt(1, appointmentId);
            ps.setString(2, userEmail);

            int rows = ps.executeUpdate();

            if (rows > 0) {
                response.sendRedirect("myAppointments.jsp?msg=cancelSuccess");
            } else {
                response.sendRedirect("myAppointments.jsp?msg=cancelFail");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("myAppointments.jsp?msg=error");
        } finally {
            try { if (ps != null) ps.close(); } catch (Exception ignored) {}
            try { if (con != null) con.close(); } catch (Exception ignored) {}
        }
    }
}
