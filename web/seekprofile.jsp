<%-- 
    Document   : seekprofile
    Created on : 13 May, 2025, 9:12:02 PM
    Author     : DELL
--%>
<%@ page import="java.sql.*" %>
<%@ page import="javax.servlet.http.HttpSession" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>RideSeeker Profile</title>
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: Arial, sans-serif;
            background-image: url("img/bg.jpg"); /* Make sure this path is correct */
            background-size: cover;
            background-position: center;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .profile-container {
            background: rgba(255, 255, 255, 0.95);
            padding: 40px;
            border-radius: 15px;
            width: 400px;
            text-align: center;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
        }

        .profile-pic {
            width: 120px;
            height: 120px;
            border-radius: 50%;
            object-fit: cover;
            border: 3px solid #ccc;
        }

        .btn {
            padding: 10px 20px;
            background-color: #007bff;
            color: white;
            border: none;
            border-radius: 5px;
            margin-top: 15px;
            cursor: pointer;
        }

        .btn:hover {
            background-color: #0056b3;
        }

        .modal {
            display: none;
            position: fixed;
            z-index: 999;
            left: 0; top: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0,0,0,0.5);
        }

        .modal-content {
            background: white;
            margin: 10% auto;
            padding: 20px;
            width: 30%;
            border-radius: 10px;
            text-align: center;
        }
    </style>
    <script>
        function openProfileDialog() {
            document.getElementById("profileDialog").style.display = "block";
        }

        function closeProfileDialog() {
            document.getElementById("profileDialog").style.display = "none";
        }
    </script>
</head>
<body>

<%
    String seekerId = (String) session.getAttribute("rideseeker_id");
    if (seekerId == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String name = "", email = "", phone = "", profileImage = "default.jpg";

    try {
        Class.forName("com.mysql.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/safeo_cars", "root", "");
        PreparedStatement pst = con.prepareStatement("SELECT name, email, phone, profile FROM rideseekers WHERE rideseeker_id = ?");
        pst.setString(1, seekerId);
        ResultSet rs = pst.executeQuery();
        if (rs.next()) {
            name = rs.getString("name");
            email = rs.getString("email");
            phone = rs.getString("phone");
            if (rs.getString("profile") != null) {
                profileImage = rs.getString("profile");
            }
        }
        rs.close();
        pst.close();
        con.close();
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>

<div class="profile-container">
    <img src="uploads/<%= profileImage %>" alt="Profile" class="profile-pic">
    <h3><%= name %></h3>
    <p>Email: <%= email %></p>
    <p>Phone: <%= phone %></p>
    <button class="btn" onclick="openProfileDialog()">Upload New Photo</button>
</div>

<!-- Upload Modal -->
<div id="profileDialog" class="modal">
    <div class="modal-content">
        <h3>Upload New Profile Photo</h3>
        <form action="UpdateSeekerProfileServlet" method="post" enctype="multipart/form-data">
            <input type="hidden" name="rideseeker_id" value="<%= seekerId %>">
            <input type="file" name="profile" required><br><br>
            <input type="submit" class="btn" value="Upload">
            <button type="button" class="btn" onclick="closeProfileDialog()">Cancel</button>
        </form>
    </div>
</div>

</body>
</html>
