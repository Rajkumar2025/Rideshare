import java.io.*;
import java.nio.file.Paths;
import java.sql.*;
import java.util.Properties;
import java.util.Random;
import javax.mail.*;
import javax.mail.internet.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 2,
    maxFileSize = 1024 * 1024 * 10,
    maxRequestSize = 1024 * 1024 * 50
)
@WebServlet("/Rideshareregister")
public class Rideshareregister extends HttpServlet {
    private static final String UPLOAD_DIR = "Images";

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
        
        String uploadPath = getServletContext().getRealPath("/") + UPLOAD_DIR;
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) {
            uploadDir.mkdir();
        }

        // Get form parameters
        String name = request.getParameter("name");
        String gender = request.getParameter("gender");
        String phone = request.getParameter("phone");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        // Get uploaded files
        Part profilePart = request.getPart("profile");
        Part aadhaarPart = request.getPart("aadhaar");
        
        String profileName = profilePart != null ? Paths.get(profilePart.getSubmittedFileName()).getFileName().toString() : null;
        String aadhaarName = aadhaarPart != null ? Paths.get(aadhaarPart.getSubmittedFileName()).getFileName().toString() : null;
        
        if (profileName == null || profileName.isEmpty()) {
            out.println("<h3>Upload failed: Profile image is required.</h3>");
            return;
        }

        // Save files to server
        String profilePath = uploadPath + File.separator + profileName;
        profilePart.write(profilePath);
        String aadhaarPath = uploadPath + File.separator + aadhaarName;
        aadhaarPart.write(aadhaarPath);

        Connection con = null;
        PreparedStatement ps = null;

        try {
            // Database Connection
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/safeo_cars", "root", "");

            // Generate a unique ridesharer_id
            String ridesharerId = generateRidesharerId(con); 

            // Generate Temporary Username
            Random rand = new Random();
            int randomNum = 100 + rand.nextInt(900); 
            String tempUsername = name.toLowerCase().replaceAll("\\s", "") + randomNum;

            // Insert into Database (Pending Status)
            String sql = "INSERT INTO ridesharers (ridesharer_id, username, name, gender, phone, email, password, profile, aadhaar, status) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
            ps = con.prepareStatement(sql);
            ps.setString(1, ridesharerId);
            ps.setString(2, tempUsername);
            ps.setString(3, name);
            ps.setString(4, gender);
            ps.setString(5, phone);
            ps.setString(6, email);
            ps.setString(7, password);
            ps.setString(8, profileName);
            ps.setString(9, aadhaarName);
            ps.setString(10, "Pending"); // Default status
            
            int i = ps.executeUpdate();
            if (i > 0) {
                sendEmail(email, tempUsername, password);
                out.println("<script>alert('Registration successful! Check your email for login details.'); location.href='Ridesharesignup.jsp';</script>");
            } else {
                out.println("<h3>Registration failed. Try again.</h3>");
            }
        } catch (Exception e) {
            e.printStackTrace();
            out.println("<h3>Error: " + e.getMessage() + "</h3>");
        } finally {
            try { if (ps != null) ps.close(); if (con != null) con.close(); } catch (Exception e) {}
        }
    }

    // Method to generate a unique ridesharer_id like "Ridesharer@002"
    private String generateRidesharerId(Connection con) throws SQLException {
        String prefix = "Ridesharer@";
        String query = "SELECT MAX(CAST(SUBSTRING(ridesharer_id, 12, LENGTH(ridesharer_id)-11) AS UNSIGNED)) FROM ridesharers";
        Statement stmt = con.createStatement();
        ResultSet rs = stmt.executeQuery(query);

        int newId = 1; // Default ID if table is empty
        if (rs.next() && rs.getInt(1) > 0) {
            newId = rs.getInt(1) + 1;
        }
        rs.close();
        stmt.close();
        
        return prefix + String.format("%03d", newId); // Format as "Ridesharer@002"
    }

    // Email Sending Method
    private void sendEmail(String recipientEmail, String username, String password) {
        final String senderEmail = "j.rajkumar2881@gmail.com";
        final String senderPassword = "fzqa ouuv unoe fyfv";

        Properties props = new Properties();
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");

        Session session = Session.getInstance(props, new javax.mail.Authenticator() {
            protected javax.mail.PasswordAuthentication getPasswordAuthentication() {
                return new javax.mail.PasswordAuthentication(senderEmail, senderPassword);
            }
        });

        try {
            Message message = new MimeMessage(session);
            message.setFrom(new InternetAddress(senderEmail));
            message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(recipientEmail));
            message.setSubject("Ridesharer Signup - Login Details");
            message.setText("Dear " + username + ",\n\nYour account has been created successfully!\n\n"
                    + "Username: " + username + "\n"
                    + "Password: " + password + "\n\n"
                    + "Please log in to your account.\n\nThank you!");
            
            Transport.send(message);
            System.out.println("Email sent successfully to: " + recipientEmail);
        } catch (MessagingException e) {
            e.printStackTrace();
        }
    }
}
