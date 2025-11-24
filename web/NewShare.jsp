<%-- 
    Document   : NewShare
    Created on : 25 Mar, 2025, 10:40:22 AM
    Author     : DELL
--%>

<%@page import="java.sql.*"%>
<%
    String nextVehicleId = "vehid@001"; // Default if no previous entries exist
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/safeo_cars", "root", "");

        // Fetch the latest ID from vehicle_details
        String query = "SELECT MAX(id) FROM ridesharedb";
        PreparedStatement pst = con.prepareStatement(query);
        ResultSet rs = pst.executeQuery();

        if (rs.next() && rs.getInt(1) > 0) {
            int newId = rs.getInt(1) + 1;
            nextVehicleId = "vehid@" + String.format("%03d", newId);
        }

        con.close();
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Share a ride</title>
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
        /* Responsive adjustments */
        @media (max-width: 768px) {
            #sidebar {
                width: 200px;
            }
            #content {
                margin-left: 210px;
            }
        }
    </style>
</head>
<body>
    <!-- Sidebar -->
    <div id="sidebar">
        <h3 class="text-center">Share a ride</h3>
        <ul class="nav flex-column"><br>
            <li class="nav-item"><a class="nav-link" href="#profile">Profile</a></li>
            <li class="nav-item dropdown">
                <a class="nav-link dropdown-toggle text-white" href="#" id="navbarDropdown" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                    Share a ride
                </a>
                <ul class="dropdown-menu" aria-labelledby="navbarDropdown">
                    <li><a class="dropdown-item" href="ride_req.jsp">New</a></li>
                    <li><a class="dropdown-item" href="">Existing</a></li>
                </ul>
            </li>
            <li class="nav-item"><a class="nav-link" href="#history">Ride History</a></li>
            <li class="nav-item"><a class="nav-link" href="#feedback">Feedback</a></li><br>
            <center><li> <a href="Ridesharer.jsp" class="btn btn-danger">Logout</a></li></center>
        </ul>
    </div>

    <!-- Main Content -->
    <div id="content">
        <h2 class="text-center">Share a Ride</h2>

        <!-- Ride Request Form -->
        <div id="request" class="card p-4 mb-4">
            <h4>Request a Ride</h4>
            <form action="InsertRideDetails.jsp" method="post">
                <div class="mb-3">
                    <label for="vehicle_id" class="form-label">Vehicle ID</label>
                    <input type="text" class="form-control" id="vehicle_id" name="vehicle_id" value="<%= nextVehicleId %>" readonly>
                </div>
                <div class="mb-3">
                    <label for="date" class="form-label">Date</label>
                    <input type="date" class="form-control" id="date" name="date" required>
                </div>
                <div class="mb-3">
                    <label for="time" class="form-label">From</label>
                    <input type="time" class="form-control" id="time" name="time" required>
                </div>
                <div class="mb-3">
                    <label for="timing" class="form-label">To</label>
                    <input type="time" class="form-control" id="timing" name="timing" required>
                </div>
                <div class="mb-3">
                    <label for="no_of_seat" class="form-label">No of Seat (Available)</label>
                    <input type="number" class="form-control" id="no_of_seat" name="no_of_seat" required>
                </div>
                <div class="mb-3">
                    <label for="Price" class="form-label">Price</label>
                    <input type="number" class="form-control" id="Price" name="Price" required>
                </div>
                
                <button type="submit" class="btn btn-primary">Request Ride</button>
            </form>
        </div>
    </div>
</body>
</html>
