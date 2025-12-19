

import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.in.model.User;

@WebServlet("/updatePassword")
public class UpdatePasswordServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        res.setContentType("text/html;charset=UTF-8");

        // ✅ Get current session safely
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("Session_user") == null) {
            res.sendRedirect("login.jsp");
            return;
        }

        // ✅ Get current user details
        User user = (User) session.getAttribute("Session_user");
        String email = user.getEmail();

        // ✅ Read form data
        String currentPass = req.getParameter("currentPassword").trim();
        String newPass = req.getParameter("newPassword").trim();
        String confirmPass = req.getParameter("confirmPassword").trim();

        // ✅ Basic validation
        if (currentPass.isEmpty() || newPass.isEmpty() || confirmPass.isEmpty()) {
            req.setAttribute("msg", "⚠️ All fields are required!");
            RequestDispatcher rd = req.getRequestDispatcher("settings.jsp");
            rd.forward(req, res);
            return;
        }

        if (!newPass.equals(confirmPass)) {
            req.setAttribute("msg", "❌ New password and Confirm password do not match!");
            RequestDispatcher rd = req.getRequestDispatcher("settings.jsp");
            rd.forward(req, res);
            return;
        }

        // ✅ Database connection
        String url = "jdbc:mysql://localhost:3306/careplus";
        String dbUser = "root";
        String dbPass = "Samim";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(url, dbUser, dbPass);

            // ✅ Check if current password is correct
            String checkQuery = "SELECT * FROM register WHERE email=? AND password=?";
            PreparedStatement ps = con.prepareStatement(checkQuery);
            ps.setString(1, email);
            ps.setString(2, currentPass);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                // ✅ Update password
                String updateQuery = "UPDATE register SET password=? WHERE email=?";
                PreparedStatement psUpdate = con.prepareStatement(updateQuery);
                psUpdate.setString(1, newPass);
                psUpdate.setString(2, email);

                int rows = psUpdate.executeUpdate();
                if (rows > 0) {
                    req.setAttribute("msg", "✅ Password updated successfully!");
                } else {
                    req.setAttribute("msg", "⚠️ Failed to update password!");
                }

                psUpdate.close();
            } else {
                req.setAttribute("msg", "❌ Current password is incorrect!");
            }

            rs.close();
            ps.close();
            con.close();

            RequestDispatcher rd = req.getRequestDispatcher("settings.jsp");
            rd.forward(req, res);

        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("msg", "⚠️ Error: " + e.getMessage());
            RequestDispatcher rd = req.getRequestDispatcher("settings.jsp");
            rd.forward(req, res);
        }
    }
}
