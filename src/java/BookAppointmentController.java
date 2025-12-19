import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.in.model.User;

@WebServlet("/BookAppointmentController")
public class BookAppointmentController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("Session_user");
        if(user == null){
            response.sendRedirect("login.jsp");
            return;
        }
        String userEmail = user.getEmail();

        String doctorIdStr = request.getParameter("doctorId");
        String appointmentDate = request.getParameter("appointmentDate");

        try {
            int doctorId = Integer.parseInt(doctorIdStr);

            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/careplus", "root", "Samim");

            // Check if appointment already exists
            String checkSql = "SELECT * FROM appointments WHERE user_email=? AND doctor_id=? AND appointment_date=?";
            PreparedStatement checkPs = con.prepareStatement(checkSql);
            checkPs.setString(1, userEmail);
            checkPs.setInt(2, doctorId);
            checkPs.setString(3, appointmentDate);
            ResultSet rs = checkPs.executeQuery();

            if(rs.next()){
                rs.close(); checkPs.close(); con.close();
                response.sendRedirect("bookDoctor.jsp?msg=alreadyBooked");
                return;
            }
            rs.close(); checkPs.close();

            // Insert new appointment
            String insertSql = "INSERT INTO appointments(user_email, doctor_id, appointment_date, status) VALUES(?,?,?,?)";
            PreparedStatement ps = con.prepareStatement(insertSql);
            ps.setString(1, userEmail);
            ps.setInt(2, doctorId);
            ps.setString(3, appointmentDate);
            ps.setString(4, "Pending");

            int rows = ps.executeUpdate();
            ps.close(); con.close();

            if(rows > 0){
                response.sendRedirect("myAppointments.jsp?msg=success");
            } else {
                response.sendRedirect("myAppointments.jsp?msg=failed");
            }

        } catch(Exception e){
            e.printStackTrace();
            response.sendRedirect("bookDoctor.jsp?msg=error");
        }
    }
}
