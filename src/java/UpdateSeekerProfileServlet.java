import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.*;
import javax.servlet.http.*;

@WebServlet("/UpdateSeekerProfileServlet")
@MultipartConfig
public class UpdateSeekerProfileServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String seekerId = request.getParameter("rideseeker_id");
        Part filePart = request.getPart("profile");
        String fileName = filePart.getSubmittedFileName();

        String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) uploadDir.mkdirs();

        filePart.write(uploadPath + File.separator + fileName);

        try {
            Class.forName("com.mysql.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/safeo_cars", "root", "");
            PreparedStatement pst = con.prepareStatement("UPDATE rideseekers SET profile = ? WHERE rideseeker_id = ?");
            pst.setString(1, fileName);
            pst.setString(2, seekerId);
            pst.executeUpdate();

            pst.close();
            con.close();

            response.sendRedirect("rideseekerProfile.jsp");
        } catch (Exception e) {
            response.getWriter().println("Database Error: " + e.getMessage());
        }
    }
}
