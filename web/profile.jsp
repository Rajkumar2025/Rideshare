<%-- 
    Document   : profile
    Created on : 29 Mar, 2025, 11:07:07 AM
    Author     : DELL
--%>
<%@ page import="java.sql.*" %>
<%@ page import="javax.servlet.http.HttpSession" %>
<!DOCTYPE html>
<html>
<head>
    <title>Ridesharer Profile</title>
    <script>
        function openProfileDialog() {
            document.getElementById("profileDialog").style.display = "block";
        }

        function closeProfileDialog() {
            document.getElementById("profileDialog").style.display = "none";
        }
    </script>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-image: url("img/ing.4.jpg"); 
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            height: 100vh;
        }

       .main-wrapper {
             position: absolute;
             left: 80px; /* Adjust as needed */
             top: 40%;
             transform: translateY(-50%);
}


        .modal {
            display: none;
            position: fixed;
            z-index: 1;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0, 0, 0, 0.4);
        }

        .modal-content {
            background-color: white;
            padding: 20px;
            margin: 15% auto;
            width: 30%;
            text-align: center;
            border-radius: 10px;
            box-shadow: 0 0 15px rgba(0, 0, 0, 0.1);
        }

        .profile-container {
            background: rgba(255, 255, 255, 0.85);
            padding: 40px;
            border-radius: 15px;
            width: 300px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
            text-align: left;
        }

        .profile-pic {
            width: 120px;
            height: 120px;
            border-radius: 50%;
            object-fit: cover;
            border: 3px solid #ddd;
        }

        .btn {
            padding: 10px 20px;
            margin-top: 15px;
            background-color: #007bff;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }

        .btn:hover {
            background-color: #0056b3;
        }

        .profile-info {
            margin-top: 20px;
            font-size: 16px;
        }
    </style>
</head>
<body>

<%
    String ridesharerId = (String) session.getAttribute("ridesharer_id");
    if (ridesharerId == null) {
        response.sendRedirect("login.jsp"); // Redirect if not logged in
        return;
    }

    String profileImage = "default.jpg";
    String name = "", email = "", phone = "";

    Connection con = null;
    PreparedStatement pst = null;
    ResultSet rs = null;

    try {
        Class.forName("com.mysql.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/safeo_cars", "root", "");
        pst = con.prepareStatement("SELECT profile, name, email, phone FROM ridesharers WHERE ridesharer_id = ?");
        pst.setString(1, ridesharerId);
        rs = pst.executeQuery();

        if (rs.next()) {
            if (rs.getString("profile") != null) {
                profileImage = rs.getString("profile");
            }
            name = rs.getString("name");
            email = rs.getString("email");
            phone = rs.getString("phone");
        }
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    } finally {
        try {
            if (rs != null) rs.close();
            if (pst != null) pst.close();
            if (con != null) con.close();
        } catch (Exception e) {
            out.println("Close error: " + e.getMessage());
        }
    }
%>

<!-- Centered Profile Container -->
<div class="main-wrapper">
    <div class="profile-container">
        <img src="uploads/<%= profileImage %>" class="profile-pic" alt="Profile Picture">
        <div class="profile-info">
            <h3><%= name %></h3>
            <p>Email: <%= email %></p>
            <p>Phone: <%= phone %></p>
        </div>
        <button class="btn" onclick="openProfileDialog()">Upload New Photo</button>
    </div>
</div>

<!-- Modal for Upload -->
<div id="profileDialog" class="modal">
    <div class="modal-content">
        <h3>Upload Profile Picture</h3>
        <form action="UpdateProfileServlet" method="post" enctype="multipart/form-data">
            <input type="hidden" name="ridesharer_id" value="<%= ridesharerId %>">
            <input type="file" name="profile" required><br><br>
            <input type="submit" value="Upload" class="btn">
            <br><br>
            <button type="button" class="btn" onclick="closeProfileDialog()">Cancel</button>
        </form>
    </div>
</div>

</body>
</html>
