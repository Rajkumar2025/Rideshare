<%-- 
    Document   : new_vehicle_details
    Created on : 25 Mar, 2025, 10:15:32 AM
    Author     : DELL
--%>

<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>New Vehicle Details</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <style>
        body {
            display: flex;
        }
        #sidebar {
            width: 250px;
            height: 100vh;
            background: #343a40;
            color: white;
            padding-top: 20px;
            position: fixed;
        }
        #content {
            margin-left: 260px;
            padding: 20px;
            width: 100%;
        }
        .nav-link {
            color: white;
        }
        .nav-link:hover {
            background: #495057;
        }
    </style>
</head>
<body>
    <!-- Database Connection and Auto-increment Veh ID -->
    <%
        String dbURL = "jdbc:mysql://localhost:3306/safeo_cars";
        String dbUser = "root";
        String dbPassword = "";
        
        String nextVehId = "Vehid@001"; // Default ID if no entries exist

        try {
            Class.forName("com.mysql.jdbc.Driver");
            Connection con = DriverManager.getConnection(dbURL, dbUser, dbPassword);
            Statement stmt = con.createStatement();
            ResultSet rs = stmt.executeQuery("SELECT MAX(CAST(SUBSTRING(veh_id, 7, 3) AS UNSIGNED)) FROM vehicle_details");

            if (rs.next() && rs.getInt(1) > 0) {
                int maxId = rs.getInt(1);
                nextVehId = "Vehid@" + String.format("%03d", maxId + 1);
            }

            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    %>

    <!-- Sidebar -->
    <div id="sidebar">
        <h3 class="text-center">New Vehicle Details</h3>
        <ul class="nav flex-column"><br>
            <li class="nav-item"><a class="nav-link" href="#profile">Profile</a></li>
            <li class="nav-item dropdown">
                <a class="nav-link dropdown-toggle text-white" href="#" id="navbarDropdown" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                    Vehicle details
                </a>
                <ul class="dropdown-menu" aria-labelledby="navbarDropdown">
                    <li><a class="dropdown-item" href="ride_req.jsp">New</a></li>
                    <li><a class="dropdown-item" href="">Existing</a></li>
                </ul>
            </li>
            <li class="nav-item dropdown">
                <a class="nav-link dropdown-toggle text-white" href="#" id="navbarDropdown" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                    Share a ride
                </a>
                <ul class="dropdown-menu" aria-labelledby="navbarDropdown">
                    <li><a class="dropdown-item" href="">New</a></li>
                    <li><a class="dropdown-item" href="">Existing</a></li>
                </ul>
            </li>
            <li class="nav-item"><a class="nav-link" href="#history">Ride History</a></li>
            <li class="nav-item"><a class="nav-link" href="#feedback">Feedback</a></li><br>
            <center><li><a href="Ridesharer.jsp" class="btn btn-danger">Logout</a></li></center>
        </ul>
    </div>

    <!-- Main Content -->
    <div id="content">
        <h2 class="text-center">New Vehicle Details</h2>

        <!-- Ride Request Form -->
        <div id="request" class="card p-4 mb-4">
            <h4>Add Details</h4>
           <form action="NewVehicleDetails" method="post" enctype="multipart/form-data">
                <div class="mb-3">
                    <label for="veh_id" class="form-label">Vehicle ID</label>
                    <input type="text" class="form-control" id="veh_id" name="veh_id" value="<%= nextVehId %>" readonly>
                </div>
                <div class="mb-3">
                    <label for="name" class="form-label">Name</label>
                    <input type="text" class="form-control" id="name" name="name" required>
                </div>
                <div class="mb-3">
                    <label for="color" class="form-label">Color</label>
                    <input type="text" class="form-control" id="color" name="color" required>
                </div>
                <div class="mb-3">
                    <label for="vehicle_no" class="form-label">Vehicle No</label>
                    <input type="text" class="form-control" id="vehicle_no" name="vehicle_no" required>
                </div>
                <div class="mb-3">
                    <label for="picture" class="form-label">Vehicle Image</label>
                    <input type="file" class="form-control" id="picture" name="picture" required>
                </div>
                <div class="mb-3">
                    <label for="Rcbook" class="form-label">Upload RC Book</label>
                    <input type="file" class="form-control" id="Rcbook" name="Rcbook" required>
                </div>
                <div class="mb-3">
                    <label for="no_of_seat" class="form-label">No of Seat (Available)</label>
                    <input type="number" class="form-control" id="no_of_seat" name="no_of_seat" required>
                </div>
                
                <button type="submit" class="btn btn-primary">Submit</button>
            </form>
        </div>
    </div>
</body>
</html>
