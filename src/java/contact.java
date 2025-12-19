
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


public class contact extends HttpServlet {

   
    protected void processRequest(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        res.setContentType("text/html;charset=UTF-8");
        PrintWriter out = res.getWriter();
        try {
              String name=req.getParameter("name");
            String EMail=req.getParameter("email");
            String message=req.getParameter("message");
            
            
            String url = "jdbc:mysql://localhost:3306/";
            String userName = "root";
            String pass = "Samim";
            
            try {
            
            Class.forName("com.mysql.cj.jdbc.Driver");

          
            Connection con = DriverManager.getConnection(url, userName, pass);

           
            String query = "INSERT INTO contact_us  (name, email, message) VALUES (?, ?, ?)";
            PreparedStatement preparedStatement = con.prepareStatement(query);
            preparedStatement.setString(1, name);
            preparedStatement.setString(2, EMail);
            preparedStatement.setString(3,message);

            int rowsAffected = preparedStatement.executeUpdate();

           if (rowsAffected > 0) {
                 
    out.println("<h3 style='color: green; font-family: Arial, sans-serif; " +
                "background-color: #e0ffe0; padding: 10px; border: 1px solid green; " +
                "border-radius: 5px; width: fit-content;'>Inserted Data Successfully</h3>");
      RequestDispatcher rd = req.getRequestDispatcher("index.html");
                rd.forward(req, res);
} else {
    out.println("<h3 style='color: red; font-family: Arial, sans-serif; " +
                "background-color: #ffe0e0; padding: 10px; border: 1px solid red; " +
                "border-radius: 5px; width: fit-content;'>Data Not Inserted</h3>");
}


            preparedStatement.close();
            con.close();

        } catch (ClassNotFoundException e) {
            out.println("<h3>Driver not found: " + e.getMessage() + "</h3>");
        } catch (SQLException e) {
            out.println("<h3>SQL Error: " + e.getMessage() + "</h3>");
        } catch (NumberFormatException e) {
            out.println("<h3>Invalid fee format: " + e.getMessage() + "</h3>");
        }
           
        } finally {
            out.close();
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
