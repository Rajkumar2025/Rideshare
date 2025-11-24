<%-- 
    Document   : view_rideseek
    Created on : 27 Mar, 2025, 10:45:25 AM
    Author     : DELL
--%>

<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ride Requests</title>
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

<div id="sidebar">
    <h3 class="text-center">Admin Dashboard</h3>
    <ul class="nav flex-column">
        
        <li class="nav-item dropdown">
          <a class="nav-link dropdown-toggle text-white" href="#" id="navbarDropdown" role="button" data-bs-toggle="dropdown" aria-expanded="false">
            Sharer
          </a>
          <ul class="dropdown-menu" aria-labelledby="navbarDropdown">
            <li><a class="dropdown-item" href="Adminapproval.jsp">New</a></li>
            <li><a class="dropdown-item" href="view_rideseek.jsp">Existing</a></li>
          </ul>
        </li>
        
         <li class="nav-link">
          <a class="nav-link text-white" href="addapp.jsp">RideSeeker</a>
        </li>
        <li class="nav-item"><a class="nav-link" href="#feedback">Feedback</a></li>
        <li class="text-center"><a href="Ridesharer.jsp" class="btn btn-danger">Logout</a></li>
    </ul>
</div>

<div id="content">
    <h2 class="text-center mb-4">Available Rides</h2>
    <table class="table table-bordered text-center">
        <thead class="table-dark">
            <tr>
                <th>Ride ID</th>
                <th>Name</th>
                <th>Pickup Location</th>
                <th>Destination</th>
                <th>Price</th>
                <th>Pickup Time</th>
                <th>Reaching Time</th>
                <th>Request Time</th>
                <th>Status</th>
            </tr>
        </thead>
        <tbody>
            <%
                Connection con = null;
                Statement stmt = null;
                ResultSet rs = null;
                
                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    con = DriverManager.getConnection("jdbc:mysql://localhost:3306/safeo_cars", "root", "");
                    stmt = con.createStatement();
                    String query = "SELECT * FROM ridesharedb";
                    rs = stmt.executeQuery(query);

                    while (rs.next()) {
            %>
            <tr>
                <td><%= rs.getInt("ride_id") %></td>
                <td><%= rs.getString("name") %></td>
                <td><%= rs.getString("pickup_location") %></td>
                <td><%= rs.getString("destination") %></td>
                <td><%= rs.getInt("price") %></td>
                <td><%= rs.getString("pickup_time") %></td>
                <td><%= rs.getString("reaching_time") %></td>
                <td><%= rs.getTimestamp("request_time") %></td>
                <td><%= rs.getString("status") %></td>
            </tr>
            <%
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                } finally {
                    if (rs != null) rs.close();
                    if (stmt != null) stmt.close();
                    if (con != null) con.close();
                }
            %>
        </tbody>
    </table>
</div>

</body>
</html>
