<%-- 
    Document   : adminshareview
    Created on : 27 Mar, 2025, 11:11:38 AM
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
            margin: 0;
            font-family: Arial, sans-serif;
        }
        #sidebar {
            width: 250px;
            height: 100vh;
            background: #343a40;
            color: white;
            padding-top: 20px;
            position: fixed;
        }
        #sidebar .nav-link {
            color: white;
        }
        #sidebar .nav-link:hover {
            background: #495057;
        }
        .main-content {
            margin-left: 250px; /* Push content away from sidebar */
            width: calc(100% - 250px); /* Adjust width dynamically */
            padding: 20px;
            background: #f8f9fa;
        }
        .table-container {
            background: white;
            padding: 15px;
            border-radius: 8px;
            box-shadow: 0px 0px 10px rgba(0, 0, 0, 0.1);
        }
        .table th {
            background: black;
            color: white;
            text-align: center;
        }
        .badge {
            font-size: 14px;
            padding: 5px 10px;
        }
    </style>
</head>
<body>

<!-- Sidebar -->
<div id="sidebar">
    <h3 class="text-center">Admin <br>Dashboard</h3>
    <ul class="nav flex-column">
        <li class="nav-item"><a class="nav-link" href="Admindash.jsp">Dashboard</a></li>
        <li class="nav-item"><a class="nav-link" href="manage_users.jsp">Manage Users</a></li>
        <li class="nav-item dropdown">
          <a class="nav-link dropdown-toggle text-white" href="#" id="navbarDropdown" role="button" data-bs-toggle="dropdown" aria-expanded="false">
            Sharer
          </a>
          <ul class="dropdown-menu" aria-labelledby="navbarDropdown">
            <li><a class="dropdown-item" href="newadmin.jsp">New</a></li>
            <li><a class="dropdown-item" href="">Existing</a></li>
          </ul>
        </li>
        <li class="text-center"><a href="admin_logout.jsp" class="btn btn-danger mt-3">Logout</a></li>
    </ul>
</div>

<!-- Main Content -->
<div class="main-content">
    <h2 class="text-center mb-4">Ridesharer Details</h2>
    <div class="table-container">
        <table class="table table-bordered text-center">
            <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>Ridesharer ID</th>
                    <th>Username</th>
                    <th>Name</th>
                    <th>Gender</th>
                    <th>Phone</th>
                    <th>Email</th>
                    <th>Password</th>
                    <th>Profile</th>
                    <th>Aadhaar</th>
                    <th>Status</th>
                </tr>
            </thead>
            <tbody>
                <%
                    Connection con = null;
                    PreparedStatement ps = null;
                    ResultSet rs = null;

                    try {
                        Class.forName("com.mysql.cj.jdbc.Driver");
                        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/safeo_cars", "root", "");
                        String query = "SELECT * FROM ridesharers"; 
                        ps = con.prepareStatement(query);
                        rs = ps.executeQuery();

                        while (rs.next()) {
                %>
                <tr>
                    <td><%= rs.getInt("id") %></td>
                    <td><%= rs.getString("ridesharer_id") %></td>
                    <td><%= rs.getString("username") %></td>
                    <td><%= rs.getString("name") %></td>
                    <td><%= rs.getString("gender") %></td>
                    <td><%= rs.getString("phone") %></td>
                    <td><%= rs.getString("email") %></td>
                    <td>******</td> <!-- Password Hidden -->
                    <td><%= rs.getString("profile") %></td>
                    <td><%= rs.getString("aadhaar") %></td>
                    <td>
                        <% if ("Pending".equals(rs.getString("status"))) { %>
                            <span class="badge bg-warning">Pending</span>
                        <% } else if ("Approved".equals(rs.getString("status"))) { %>
                            <span class="badge bg-success">Approved</span>
                        <% } else { %>
                            <span class="badge bg-danger">Rejected</span>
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
</div>

</body>
</html>
