import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

@MultipartConfig(maxFileSize = 16177215) // Handle file uploads
@WebServlet("/NewVehicleDetails")
public class NewVehicleDetails extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String vehId = request.getParameter("veh_id");
        String name = request.getParameter("name");
        String color = request.getParameter("color");
        String vehicleNo = request.getParameter("vehicle_no");
        Part picture = request.getPart("picture");
        Part rcbook = request.getPart("Rcbook");
        String noOfSeatStr = request.getParameter("no_of_seat");

        // ✅ Validate Seat Number
        if (noOfSeatStr == null || noOfSeatStr.trim().isEmpty()) {
            response.getWriter().println("<script>alert('Error: Seat number is required!'); location.href='new_vehicle_details.jsp';</script>");
            return;
        }

        int noOfSeat;
        try {
            noOfSeat = Integer.parseInt(noOfSeatStr);
            if (noOfSeat <= 0) {
                response.getWriter().println("<script>alert('Error: Seat number must be greater than 0!'); location.href='new_vehicle_details.jsp';</script>");
                return;
            }
        } catch (NumberFormatException e) {
            response.getWriter().println("<script>alert('Error: Invalid seat number!'); location.href='new_vehicle_details.jsp';</script>");
            return;
        }

        try {
            Class.forName("com.mysql.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/safeo_cars", "root", "");

            String query = "INSERT INTO vehicle_details (veh_id, name, color, vehicle_no, picture, rcbook, no_of_seat) VALUES (?, ?, ?, ?, ?, ?, ?)";
            PreparedStatement pstmt = con.prepareStatement(query);
            pstmt.setString(1, vehId);
            pstmt.setString(2, name);
            pstmt.setString(3, color);
            pstmt.setString(4, vehicleNo);
            pstmt.setBinaryStream(5, picture.getInputStream(), picture.getSize());
            pstmt.setBinaryStream(6, rcbook.getInputStream(), rcbook.getSize());
            pstmt.setInt(7, noOfSeat);

            int result = pstmt.executeUpdate();
            if (result > 0) {
                response.getWriter().println("<script>alert('Inserted Successfully..!'); location.href='new_vehicle_details.jsp';</script>");
            } else {
                response.getWriter().println("<script>alert('Error: Vehicle not added!'); location.href='new_vehicle_details.jsp';</script>");
            }

            con.close();
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("<script>alert('Database Error: " + e.getMessage() + "'); location.href='new_vehicle_details.jsp';</script>");
        }
    }
}
