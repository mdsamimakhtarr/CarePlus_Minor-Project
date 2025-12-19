import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/AdminLogin")
public class AdminLogin extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest req, HttpServletResponse res) 
            throws ServletException, IOException {

        res.setContentType("text/html;charset=UTF-8");

        String email = req.getParameter("email").trim();
        String password = req.getParameter("password").trim();

        String url = "jdbc:mysql://localhost:3306/careplus";
        String dbUser = "root";
        String dbPass = "Samim";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(url, dbUser, dbPass);

            String query = "SELECT * FROM admin WHERE email=? AND password=?";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, email);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                // Set session attributes
                HttpSession session = req.getSession();
                session.setAttribute("adminEmail", rs.getString("email"));
                session.setAttribute("adminName", rs.getString("name"));

                // Redirect to dashboard
                res.sendRedirect("admin_dashboard.jsp");
            } else {
                req.setAttribute("msg", "❌ Invalid Email or Password!");
                req.getRequestDispatcher("AdminLogin.jsp").forward(req, res);
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("msg", "⚠️ Error: " + e.getMessage());
            req.getRequestDispatcher("AdminLogin.jsp").forward(req, res);
        }
    }

    protected void doGet(HttpServletRequest req, HttpServletResponse res) 
            throws ServletException, IOException {
        doPost(req, res);
    }
}
