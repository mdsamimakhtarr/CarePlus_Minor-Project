import java.io.File;
import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.Timestamp;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

@WebServlet("/UploadPrescriptionServlet")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 1,  // 1MB
    maxFileSize = 1024 * 1024 * 10,       // 10MB
    maxRequestSize = 1024 * 1024 * 15     // 15MB
)
public class UploadPrescriptionServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private static final String UPLOAD_DIR = "uploads";

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        com.in.model.User user = (com.in.model.User) session.getAttribute("Session_user");
        if(user == null){
            response.sendRedirect("login.jsp");
            return;
        }

        String patientName = request.getParameter("patientName");
        int patientAge = Integer.parseInt(request.getParameter("patientAge"));

        // Upload path
        String applicationPath = request.getServletContext().getRealPath("");
        String uploadPath = applicationPath + File.separator + UPLOAD_DIR;
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) uploadDir.mkdirs();

        Part filePart = request.getPart("prescriptionFile");
        String fileName = new File(filePart.getSubmittedFileName()).getName();
        String filePath = UPLOAD_DIR + File.separator + fileName; // relative path

        // Save file on server
        filePart.write(uploadPath + File.separator + fileName);

        // Save data in DB
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/careplus","root","Samim");

            String sql = "INSERT INTO prescriptions (patient_name, patient_age, file_path, upload_time, user_email) "
                       + "VALUES (?, ?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, patientName);
            ps.setInt(2, patientAge);
            ps.setString(3, filePath); // save relative path
            ps.setTimestamp(4, new Timestamp(System.currentTimeMillis()));
           ps.setString(5, user.getEmail()); // store logged-in user's email
 // associate with user email

            int i = ps.executeUpdate();
            ps.close();
            con.close();

            if(i > 0) {
                response.sendRedirect("viewPrescriptions.jsp?msg=success");
            } else {
                response.sendRedirect("viewPrescriptions.jsp?msg=fail");
            }
        } catch(Exception e) {
            e.printStackTrace();
            response.sendRedirect("viewPrescriptions.jsp?msg=error");
        }
    }
}
