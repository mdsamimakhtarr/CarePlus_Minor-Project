import java.io.*;
import javax.servlet.*;
import javax.servlet.annotation.*;
import javax.servlet.http.*;
import java.sql.*;

@WebServlet("/UploadReportServlet")
@MultipartConfig(fileSizeThreshold = 1024 * 1024, maxFileSize = 10 * 1024 * 1024)
public class UploadReportServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int bookingId = Integer.parseInt(request.getParameter("booking_id"));
        Part filePart = request.getPart("report_file");

        String fileName = System.currentTimeMillis() + "_" + filePart.getSubmittedFileName();
        String uploadPath = getServletContext().getRealPath("") + File.separator + "reports";

        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) uploadDir.mkdir();

        String filePath = uploadPath + File.separator + fileName;
        filePart.write(filePath);

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/careplus", "root", "Samim");
            String query = "UPDATE lab_bookings SET status='Report Sent', report_file=? WHERE id=?";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, fileName);
            ps.setInt(2, bookingId);
            ps.executeUpdate();
            con.close();

            response.sendRedirect("admin_lab.jsp?msg=Report uploaded successfully!");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admin_lab.jsp?msg=Error uploading report!");
        }
    }
}
