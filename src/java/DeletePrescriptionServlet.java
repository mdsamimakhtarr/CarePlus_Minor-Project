import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/DeletePrescriptionServlet")
public class DeletePrescriptionServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String idStr = request.getParameter("id");
        if(idStr != null) {
            int id = Integer.parseInt(idStr);
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/careplus","root","Samim");
                
                // Optional: Delete the file from server as well
                PreparedStatement psSelect = con.prepareStatement("SELECT file_path FROM prescriptions WHERE id=?");
                psSelect.setInt(1, id);
                ResultSet rs = psSelect.executeQuery();
                if(rs.next()) {
                    String filePath = rs.getString("file_path");
                    java.io.File file = new java.io.File(filePath);
                    if(file.exists()) file.delete();
                }
                rs.close();
                psSelect.close();
                
                // Delete record from DB
                PreparedStatement ps = con.prepareStatement("DELETE FROM prescriptions WHERE id=?");
                ps.setInt(1, id);
                ps.executeUpdate();
                ps.close();
                con.close();
                
                response.sendRedirect("viewPrescriptions.jsp");
            } catch(Exception e) {
                e.printStackTrace();
                response.getWriter().println("Error: " + e.getMessage());
            }
        }
    }
}
