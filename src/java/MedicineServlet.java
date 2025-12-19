import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.util.List;
import java.util.Map;
import java.util.ArrayList;
import java.util.HashMap;


public class MedicineServlet extends HttpServlet {

    private static final String DB_URL = "jdbc:mysql://localhost:3306/careplus";
    private static final String DB_USER = "root";
    private static final String DB_PASS = "Samim";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String search = request.getParameter("search");
       List<Map<String, String>> medicines = new ArrayList<Map<String, String>>();
        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            // ✅ Load JDBC Driver
            Class.forName("com.mysql.cj.jdbc.Driver");

            // ✅ Connect to Database
            con = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);

            // ✅ Build SQL Query
            String sql = "SELECT * FROM medicines";
            if (search != null && !search.trim().isEmpty()) {
                sql += " WHERE name LIKE ?";
            }

            ps = con.prepareStatement(sql);

            if (search != null && !search.trim().isEmpty()) {
                ps.setString(1, "%" + search.trim() + "%");
            }

            // ✅ Execute Query
            rs = ps.executeQuery();

            // ✅ Fetch Data
            while (rs.next()) {
                Map<String, String> med = new HashMap<String, String>();

                med.put("id", String.valueOf(rs.getInt("id")));
                med.put("name", rs.getString("name"));
                med.put("description", rs.getString("description"));
                med.put("price", rs.getString("price"));
                med.put("stock", rs.getString("stock"));
                medicines.add(med);
            }

        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception ignored) {}
            try { if (ps != null) ps.close(); } catch (Exception ignored) {}
            try { if (con != null) con.close(); } catch (Exception ignored) {}
        }

        // ✅ Send data to JSP
        request.setAttribute("medicines", medicines);
        RequestDispatcher rd = request.getRequestDispatcher("medicine_list.jsp");
        rd.forward(request, response);
    }
}
