import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class Query extends HttpServlet {
    private static final String DB_URL = "jdbc:mysql://localhost:3306/careplus";
    private static final String DB_USER = "root";   // change if needed
    private static final String DB_PASS = "Samim";   // change if needed

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String message = request.getParameter("message");

        Connection con = null;
        PreparedStatement ps = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);

            String sql = "INSERT INTO queries  (name, email, message) VALUES (?, ?, ?)";
            ps = con.prepareStatement(sql);
            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, message);

            int result = ps.executeUpdate();

            if (result > 0) {
                response.sendRedirect("index.html"); // after success
            } else {
                response.sendRedirect("index.html"); // on failure
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("index.html");
        } finally {
            try { if (ps != null) ps.close(); if (con != null) con.close(); } catch (Exception ex) {}
        }
    }
}
