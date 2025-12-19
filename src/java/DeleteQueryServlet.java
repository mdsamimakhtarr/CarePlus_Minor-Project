import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class DeleteQueryServlet extends HttpServlet {
    private static final String DB_URL = "jdbc:mysql://localhost:3306/careplus";
    private static final String DB_USER = "root";
    private static final String DB_PASS = "Samim";

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("id");

        if (id != null) {
            Connection con = null;
            PreparedStatement ps = null;
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                con = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);

                String sql = "DELETE FROM queries WHERE id=?";
                ps = con.prepareStatement(sql);
                ps.setInt(1, Integer.parseInt(id));

                ps.executeUpdate();
            } catch (Exception e) {
                e.printStackTrace();
            } finally {
                try { if(ps != null) ps.close(); if(con != null) con.close(); } catch(Exception ex){}
            }
        }
        response.sendRedirect("admin_queries.jsp"); // redirect back to admin page
    }
}
