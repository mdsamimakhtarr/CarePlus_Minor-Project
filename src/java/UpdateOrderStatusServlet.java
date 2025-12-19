import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/UpdateOrderStatusServlet")
public class UpdateOrderStatusServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String orderId = request.getParameter("order_id");
        String action = request.getParameter("action");
        String newStatus = "";

        if ("approve".equalsIgnoreCase(action)) {
            newStatus = "Approved";
        } else if ("reject".equalsIgnoreCase(action)) {
            newStatus = "Rejected";
        }

        String DB_URL = "jdbc:mysql://localhost:3306/careplus";
        String DB_USER = "root";
        String DB_PASS = "Samim";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
            PreparedStatement pst = con.prepareStatement("UPDATE orders SET status=? WHERE id=?");
            pst.setString(1, newStatus);
            pst.setInt(2, Integer.parseInt(orderId));
            pst.executeUpdate();
            con.close();

            response.sendRedirect("admin_orders.jsp?msg=Order status updated successfully!");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admin_orders.jsp?error=" + e.getMessage());
        }
    }
}
