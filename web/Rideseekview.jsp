<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Search Rides</title>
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
    <!-- Sidebar -->
    <div id="sidebar">
        <h3 class="text-center">Rideseeker Dashboard</h3>
        <ul class="nav flex-column"><br>
            <li class="nav-item"><a class="nav-link" href="#profile">Profile</a></li>
            
            <li class="nav-item dropdown">
                <a class="nav-link dropdown-toggle text-white" href="#" id="navbarDropdown" role="button" data-bs-toggle="dropdown" aria-expanded="false">Share a ride</a>
                <ul class="dropdown-menu" aria-labelledby="navbarDropdown">
                    <li><a class="dropdown-item" href="ride_req.jsp">New</a></li>
                    <li><a class="dropdown-item" href="bookings.jsp">Existing</a></li>
                </ul>
            </li>
            <li class="nav-item"><a class="nav-link" href="#feedback">Feedback</a></li><br>
            <center><li><a href="Ridesharer.jsp" class="btn btn-danger">Logout</a></li></center>
        </ul>
    </div>

    <!-- Main Content -->
    <div id="content">
        <h2 class="text-center">Available Rides</h2>
        <div class="card p-4 mb-4">
            <table class="table table-bordered text-center">
                <thead class="table-dark">
                    <tr>
                        <th>Name</th>
                        <th>Pickup Location</th>
                        <th>Destination</th>
                        <th>Price</th>
                        <th>Pickup Time</th>
                        <th>Book Ride</th>
                    </tr>
                </thead>
                <tbody>
                    <% Connection con = null;
                       Statement stmt = null;
                       ResultSet rs = null;
                       try {
                           Class.forName("com.mysql.cj.jdbc.Driver");
                           con = DriverManager.getConnection("jdbc:mysql://localhost:3306/safeo_cars", "root", "");
                           stmt = con.createStatement();
                           String query = "SELECT * FROM ridesharedb WHERE status='Pending'";
                           rs = stmt.executeQuery(query);
                           while (rs.next()) { %>
                    <tr>
                        <td><%= rs.getString("name") %></td>
                        <td><%= rs.getString("pickup_location") %></td>
                        <td><%= rs.getString("destination") %></td>
                        <td><%= rs.getString("price") %></td>
                        <td><%= rs.getString("pickup_time") %></td>
                        <td>
                            <form action="BookRide.jsp" method="post">
                                <input type="hidden" name="ride_id" value="<%= rs.getInt("ride_id") %>">
                                <button type="submit" class="btn btn-primary">Book a Ride</button>
                            </form>
                        </td>
                    </tr>
                    <% } } catch (Exception e) { e.printStackTrace(); }
                       finally {
                           if (rs != null) rs.close();
                           if (stmt != null) stmt.close();
                           if (con != null) con.close();
                       }
                    %>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>