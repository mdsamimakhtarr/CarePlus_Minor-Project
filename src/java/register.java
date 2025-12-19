import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.RequestDispatcher;

public class register extends HttpServlet {

    protected void processRequest(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        res.setContentType("text/html;charset=UTF-8");

        String name = req.getParameter("full_name");
        String email = req.getParameter("email");
        String password = req.getParameter("pass");

        String url = "jdbc:mysql://localhost:3306/careplus";
        String dbUser = "root";
        String dbPass = "Samim";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(url, dbUser, dbPass);

            String query = "INSERT INTO register (name, email, password) VALUES (?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, password);

            int rowsAffected = ps.executeUpdate();

            if (rowsAffected > 0) {
                req.setAttribute("msg", "✅ Registration Successful! Please login.");
                RequestDispatcher rd = req.getRequestDispatcher("login.jsp");
                rd.forward(req, res);
            } else {
                req.setAttribute("msg", "❌ Registration Failed! Try again.");
                RequestDispatcher rd = req.getRequestDispatcher("register.jsp");
                rd.forward(req, res);
            }

            ps.close();
            con.close();

        } catch (ClassNotFoundException e) {
            req.setAttribute("msg", "Driver not found: " + e.getMessage());
            RequestDispatcher rd = req.getRequestDispatcher("register.jsp");
            rd.forward(req, res);
        } catch (SQLException e) {
            req.setAttribute("msg", "SQL Error: " + e.getMessage());
            RequestDispatcher rd = req.getRequestDispatcher("register.jsp");
            rd.forward(req, res);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }
}
