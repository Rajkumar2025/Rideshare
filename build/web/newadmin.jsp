<%-- 
    Document   : newadmin
    Created on : 27 Mar, 2025, 10:57:13 AM
    Author     : DELL
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - Ridesharer Approvals</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <style>
        body {
            display: flex;
            min-height: 100vh;
        }
        /* Sidebar Styling */
        #sidebar {
            width: 200px;
            height: 100vh;
            background: #212529; /* Matching Image */
            color: white;
            padding-top: 10px;
            position: fixed;
        }
        #sidebar h3 {
            text-align: center;
            font-size: 1.5rem;
            padding-bottom: 10px;
        }
        .nav-link {
            color: white;
            padding: 10px;
            font-size: 1rem;
        }
        .nav-link:hover {
            background: #495057; /* Hover effect */
        }
        #content {
            margin-left:20px;
            padding: 20px;
            width: 100%;
        }
        @media (max-width: 768px) {
            #sidebar {
                width: 150px;
            }
            #content {
                margin-left: 210px;
            }
        }
    </style>
</head>
<body>

<!-- Sidebar Menu -->
  <div class="d-flex">
    <div class="sidebar bg-dark text-white p-3" style="width: 250px; height: 100vh;">
        <h3 class="text-center">Admin Dashboard</h3><br>
      <ul class="nav flex-column">
        <li class="nav-item">
          <a class="nav-link text-white" href="">RideShare</a>
        </li>
        <li class="nav-item dropdown">
          <a class="nav-link dropdown-toggle text-white" href="#" id="navbarDropdown" role="button" data-bs-toggle="dropdown" aria-expanded="false">
            Sharer
          </a>
          <ul class="dropdown-menu" aria-labelledby="navbarDropdown">
            <li><a class="dropdown-item" href="">New</a></li>
            <li><a class="dropdown-item" href="">Existing</a></li>
          </ul>
        </li>
        
        <li class="nav-item dropdown">
          <a class="nav-link dropdown-toggle text-white" href="#" id="navbarDropdown" role="button" data-bs-toggle="dropdown" aria-expanded="false">
            Available Rides
          </a>
          <ul class="dropdown-menu" aria-labelledby="navbarDropdown">
            <li><a class="dropdown-item" href="">New</a></li>
            <li><a class="dropdown-item" href="">Existing</a></li>
          </ul>
        </li>


        <br>
        <center> <a href="Rideseeker.jsp" class="btn btn-danger">Logout</a> </center>
      </ul>
    </div>
  </div>

<!-- Main Content -->

<div id="content">
    <h2 class="text-center mb-4">Ridesharer Approvals</h2>

    <table class="table table-bordered text-center">
        <thead class="table-dark">
            <tr>
                <th>ID</th>
                <th>Ridesharer ID</th>
                <th>Name</th>
                <th>Phone</th>
                <th>Email</th>
                <th>Status</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
            <%
                Connection con = null;
                PreparedStatement ps = null;
                ResultSet rs = null;

                try {
                    Class.forName("com.mysql.jdbc.Driver");
                    con = DriverManager.getConnection("jdbc:mysql://localhost:3306/safeo_cars", "root", "");
                    String query = "SELECT * FROM ridesharer_requests"; // Adjust table name
                    ps = con.prepareStatement(query);
                    rs = ps.executeQuery();

                    while (rs.next()) {
            %>
            <tr>
                <td><%= rs.getInt("id") %></td>
                <td><%= rs.getString("ridesharer_id") != null ? rs.getString("ridesharer_id") : "Not Assigned" %></td>
                <td><%= rs.getString("name") %></td>
                <td><%= rs.getString("phone") %></td>
                <td><%= rs.getString("email") %></td>
                <td>
                    <% if ("Pending".equals(rs.getString("status"))) { %>
                        <span class="badge bg-warning">Pending</span>
                    <% } else { %>
                        <span class="badge bg-success">Approved</span>
                    <% } %>
                </td>
                <td>
                    <% if ("Pending".equals(rs.getString("status"))) { %>
                        <a href="AdminApprovalServlet?action=approve&id=<%= rs.getInt("id") %>" class="btn btn-success btn-sm">Approve</a>
                        <a href="AdminApprovalServlet?action=reject&id=<%= rs.getInt("id") %>" class="btn btn-danger btn-sm">Reject</a>
                    <% } else { %>
                        <span class="text-success">Approved</span>
                    <% } %>
                </td>
            </tr>
            <%
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                } finally {
                    if (rs != null) rs.close();
                    if (ps != null) ps.close();
                    if (con != null) con.close();
                }
            %>
        </tbody>
    </table>
</div>

</body>
</html>
