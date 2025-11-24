import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(urlPatterns = {"/AdminApproveRidesharer"}) // Servlet URL pattern
public class AdminApproveRidesharer extends HttpServlet {

    // Handle POST request to approve/reject ridesharer
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        // Get the ridesharer_id and action parameters from the form
        String ridesharerId = request.getParameter("ridesharer_id");
        String action = request.getParameter("action");

        // Debugging: Print values of received parameters
        System.out.println("ridesharer_id: " + ridesharerId);
        System.out.println("action: " + action);

        // Check if the parameters are null
        if (ridesharerId == null || action == null) {
            out.println("<script>alert('Missing ridesharer ID or action!'); window.location='admin_approval.jsp';</script>");
            return; // Stop execution if parameters are missing
        }

        // Determine the status based on the action value (Approve or Reject)
        String status = action.equalsIgnoreCase("Approve") ? "Approved" : "Rejected";

        // Database connection and update logic
        Connection con = null;
        PreparedStatement ps = null;
        PreparedStatement psCheck = null;
        ResultSet rs = null;

        try {
            // Load MySQL JDBC driver
            Class.forName("com.mysql.jdbc.Driver");

            // Establish database connection
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/safeo_cars", "root", "");

            // Check if the ridesharer_id exists
            psCheck = con.prepareStatement("SELECT COUNT(*) FROM ridesharers WHERE ridesharer_id = ?");
            psCheck.setString(1, ridesharerId);
            rs = psCheck.executeQuery();
            if (rs.next() && rs.getInt(1) == 0) {
                out.println("<script>alert('Ridesharer ID does not exist!'); </script>");
                return; // Stop if the ID doesn't exist
            }

            // Prepare and execute the SQL update query
            ps = con.prepareStatement("UPDATE ridesharers SET status = ? WHERE ridesharer_id = ?");
            ps.setString(1, status);
            ps.setString(2, ridesharerId);
            int updated = ps.executeUpdate();

            // Debugging: Log the result of the update
            System.out.println("Rows updated: " + updated);

            // Provide feedback to the user
            if (updated > 0) {
                out.println("<script>alert('Ridesharer " + status + " successfully!'); window.location='Admindash.jsp';</script>");
            } else {
                out.println("<script>alert('Failed to update ridesharer status!');</script>");
            }

        } catch (ClassNotFoundException e) {
            out.println("<script>alert('JDBC Driver not found!');</script>");
        } catch (SQLException e) {
            out.println("<script>alert('Database error: " + e.getMessage() + "');</script>");
        } finally {
            try {
                if (rs != null) rs.close();
                if (psCheck != null) psCheck.close();
                if (ps != null) ps.close();
                if (con != null) con.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
}
