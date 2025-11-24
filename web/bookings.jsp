<%-- 
    Document   : bookings
    Created on : 21 Mar, 2025, 9:35:12 PM
    Author     : DELL
--%>

<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Rideshare Dashboard</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <style>
        body {
            display: flex;
            height: 100vh;
        }
        #sidebar {
            width: 250px;
            height: 100vh;
            background: #343a40;
            color: white;
            padding-top: 20px;
            position: fixed;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }
        #sidebar .nav {
            flex-grow: 1;
        }
        #content {
            margin-left: 260px;
            padding: 20px;
            width: 100%;
        }
        .nav-link {
            color: white;
            transition: background 0.3s ease-in-out, padding-left 0.3s;
        }
        .nav-link:hover {
            background: #495057;
            padding-left: 15px;
        }
        /* Neat Logout Button */
        .logout-btn {
            width: 90%;
            margin: 10px auto;
            padding: 10px;
            background: #dc3545;
            color: white;
            text-decoration: none;
            text-align: center;
            border-radius: 5px;
            font-weight: bold;
            transition: all 0.3s ease-in-out;
        }
        .logout-btn:hover {
            background: #b02a37;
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
    <div id="sidebar">
        <div>
            <h4 class="text-center">Ride Seeker Dashboard</h4>
            <ul class="nav flex-column"><br>
                <li class="nav-item"><a class="nav-link" href="Rideseekview.jsp">Search Rides</a></li>
                <li class="nav-item"><a class="nav-link" href="./bookings.jsp">My bookings</a></li><br>
                <center><li> <a href="Rideseeker.jsp"class="btn btn-danger" >Logout</a></li></center>
            </ul>
        </div>
    </div>

<div class="container mt-5 d-flex flex-column align-items-center">
    <h2 class="text-center ">Booked Rides</h2>

    <h4 class="text-success text-center mb-4">Accepted Rides</h4>

    <div class="w-75">
        <table class="table table-bordered text-center">
            <thead class="table-success">
                <tr>
                    <th>Ride ID</th>
                    <th>Rider Name</th>
                    <th>Pickup Location</th>
                    <th>Destination</th>
                    <th>Time</th>
                    <th>Status</th>
                </tr>
            </thead>
            <tbody>
                <%
                    Connection con = null;
                    Statement stmt = null;
                    ResultSet rs = null;

                    try {
                        Class.forName("com.mysql.jdbc.Driver");
                        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/safeo_cars", "root", "");
                        stmt = con.createStatement();
                        rs = stmt.executeQuery("SELECT * FROM rideSharedb WHERE status='Accepted'");
//                        rs=stmt.executeQuery("DELETE *FROM ridesharedb WHERE satus='Cancelled'");
                        while (rs.next()) {
                %>
                <tr>
                    <td><%= rs.getInt("ride_id") %></td>
                    <td><%= rs.getString("name") %></td>
                    <td><%= rs.getString("pickup_location") %></td>
                    <td><%= rs.getString("destination") %></td>
                    <td><%= rs.getString("pickup_time") %></td>
                    <td><span class="badge bg-success">Accepted</span></td>
                    <!--<td><span class="badge bg-success">Cancelled<</span></td>-->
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
    
</div>

      
</body>
</html>