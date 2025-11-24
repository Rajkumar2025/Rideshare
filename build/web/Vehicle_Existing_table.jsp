<%-- 
    Document   : Vehicle_Existing_table
    Created on : 26 Mar, 2025, 10:17:11 AM
    Author     : DELL
--%>

<%@ page import="java.sql.*, java.util.Base64" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Vehicle Details - Rideshare Dashboard</title>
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
        table {
            background: white;
        }
        th, td {
            text-align: center;
            vertical-align: middle;
        }
        /* Responsive */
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
        <h3 class="text-center">Ridesharer Dashboard</h3>
        <ul class="nav flex-column"><br>
            <li class="nav-item"><a class="nav-link" href="#profile">Profile</a></li>
            <li class="nav-item dropdown">
                <a class="nav-link dropdown-toggle text-white" href="#" id="navbarDropdown" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                    Vehicle details
                </a>
                <ul class="dropdown-menu" aria-labelledby="navbarDropdown">
                    <li><a class="dropdown-item" href="new_vehicle_details.jsp">New</a></li>
                    <li><a class="dropdown-item" href="view_vehicle.jsp">Existing</a></li>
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
        <h2 class="text-center">Vehicle Details</h2>

        <!-- Vehicle Details Table -->
        <div class="card p-4">
            <table class="table table-bordered table-hover">
                <thead class="table-dark">
                    <tr>
                        <th>Vehicle ID</th>
                        <th>Name</th>
                        <th>Color</th>
                        <th>Vehicle No</th>
                        <th>Picture</th>
                        <th>RC Book</th>
                        <th>No. of Seats</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        Connection conn = null;
                        Statement stmt = null;
                        ResultSet rs = null;

                        try {
                            Class.forName("com.mysql.cj.jdbc.Driver");
                            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/safeo_cars", "root", "");
                            stmt = conn.createStatement();
                            rs = stmt.executeQuery("SELECT * FROM vehicle_details");

                            while (rs.next()) {
                                String veh_id = rs.getString("veh_id");
                                String name = rs.getString("name");
                                String color = rs.getString("color");
                                String vehicle_no = rs.getString("vehicle_no");
                                int no_of_seat = rs.getInt("no_of_seat");

                                // Convert BLOB to Base64 for display
                                byte[] pictureData = rs.getBytes("picture");
                                String pictureBase64 = (pictureData != null) ? "data:image/jpeg;base64," + Base64.getEncoder().encodeToString(pictureData) : "";

                                byte[] rcbookData = rs.getBytes("rcbook");
                                String rcbookBase64 = (rcbookData != null) ? "data:image/jpeg;base64," + Base64.getEncoder().encodeToString(rcbookData) : "";

                    %>
                    <tr>
                        <td><%= veh_id %></td>
                        <td><%= name %></td>
                        <td><%= color %></td>
                        <td><%= vehicle_no %></td>
                        <td>
                            <% if (!pictureBase64.isEmpty()) { %>
                                <img src="<%= pictureBase64 %>" width="100px" height="70px">
                            <% } else { %>
                                No Image
                            <% } %>
                        </td>
                        <td>
                            <% if (!rcbookBase64.isEmpty()) { %>
                                <img src="<%= rcbookBase64 %>" width="100px" height="70px">
                            <% } else { %>
                                No Image
                            <% } %>
                        </td>
                        <td><%= no_of_seat %></td>
                    </tr>
                    <%
                            }
                        } catch (Exception e) {
                            e.printStackTrace();
                        } finally {
                            if (rs != null) rs.close();
                            if (stmt != null) stmt.close();
                            if (conn != null) conn.close();
                        }
                    %>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>
