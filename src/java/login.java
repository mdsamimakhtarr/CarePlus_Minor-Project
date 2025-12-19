
import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import javax.servlet.RequestDispatcher;
import com.in.model.User;

@WebServlet("/login")
public class login extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        res.setContentType("text/html;charset=UTF-8");

        String email = req.getParameter("email").trim().toLowerCase();
        String password = req.getParameter("pass").trim();

        String url = "jdbc:mysql://localhost:3306/careplus";
        String dbUser = "root";
        String dbPass = "Samim";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(url, dbUser, dbPass);

            String query = "SELECT * FROM register WHERE TRIM(email)=? AND TRIM(password)=?";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                User user = new User();
                user.setName(rs.getString("name"));
                user.setEmail(rs.getString("email"));

                HttpSession session = req.getSession();
                session.setAttribute("Session_user", user);

                req.setAttribute("msg", "✅ Login Successful!");
                RequestDispatcher rd = req.getRequestDispatcher("Profile.jsp");
                rd.forward(req, res);
            } else {
                req.setAttribute("msg", "❌ Invalid Email or Password!");
                RequestDispatcher rd = req.getRequestDispatcher("login.jsp");
                rd.forward(req, res);
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("msg", "⚠️ Error: " + e.getMessage());
            RequestDispatcher rd = req.getRequestDispatcher("login.jsp");
            rd.forward(req, res);
        }
    }
}
