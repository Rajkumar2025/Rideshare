package CompleteRideServlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/CompleteRideServlet")
public class CompleteRideServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String rideId = request.getParameter("ridesharer_id");

        try {
            // Database Connection
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/rideshareDB", "root", "");

            // Debugging: Print ride ID
            System.out.println("Ride ID received: " + rideId);

            // Update status_2 to "Completed"
            String query = "UPDATE ridesharers SET status_2 = 'Completed' WHERE id = ?";
            PreparedStatement pst = con.prepareStatement(query);
            pst.setString(1, rideId);

            int rowsUpdated = pst.executeUpdate();
            System.out.println("Rows updated: " + rowsUpdated);

            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        // Redirect back to the dashboard
        response.sendRedirect("completeride.jsp");
    }
}
