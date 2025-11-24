<%-- 
    Document   : addapp
    Created on : 28 Mar, 2025, 12:19:13 PM
    Author     : DELL
--%>

<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Admin Dashboard - Ride Seeker Approvals</title>
    
    <!-- Bootstrap CDN for Styling -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <!-- Custom CSS -->
    <style>
        body {
            background-color: #f8f9fa;
            font-family: Arial, sans-serif;
        }
        .container {
            margin-top: 30px;
        }
        .table {
            background-color: #ffffff;
            border-radius: 10px;
            box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.1);
        }
        .btn-accept {
            background-color: #28a745;
            color: white;
        }
        .btn-reject {
            background-color: #dc3545;
            color: white;
        }
        .search-box {
            margin-bottom: 15px;
        }
    </style>

    <!-- JavaScript to Handle Status Update -->
    <script>
        function updateStatus(id, status) {
            if (confirm("Are you sure you want to " + status + " this request?")) {
                window.location.href = "UpdateRideseekerStatus?id=" + id + "&status=" + status;
            }
        }

        // JavaScript for Search Functionality
        function searchTable() {
            let input = document.getElementById("searchInput").value.toUpperCase();
            let table = document.getElementById("rideSeekerTable");
            let tr = table.getElementsByTagName("tr");

            for (let i = 1; i < tr.length; i++) {
                let td = tr[i].getElementsByTagName("td");
                let found = false;
                for (let j = 0; j < td.length; j++) {
                    if (td[j] && td[j].innerHTML.toUpperCase().indexOf(input) > -1) {
                        found = true;
                        break;
                    }
                }
                tr[i].style.display = found ? "" : "none";
            }
        }
    </script>
</head>

<body>

<div class="container">
    <h2 class="text-center text-primary">Admin Dashboard - Ride Seeker Approvals</h2>

    <!-- Search Box -->
    <input type="text" id="searchInput" class="form-control search-box" placeholder="Search Ride Seekers..." onkeyup="searchTable()">

    <div class="table-responsive">
        <table class="table table-bordered table-hover" id="rideSeekerTable">
            <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>Custom ID</th>
                    <th>Name</th>
                    <th>Gender</th>
                    <th>DOB</th>
                    <th>Phone</th>
                    <th>Email</th>
                    <th>Aadhaar</th>
                    <th>Status</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>

            <%
                try {
                    Class.forName("com.mysql.jdbc.Driver");
                    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/safeo_cars", "root", "");
                    Statement stmt = con.createStatement();
                    ResultSet rs = stmt.executeQuery("SELECT * FROM rideseekers WHERE status = 'Pending'");

                    while (rs.next()) {
            %>
            <tr>
                <td><%= rs.getInt("id") %></td>
                <td><%= rs.getString("custom_id") %></td>
                <td><%= rs.getString("name") %></td>
                <td><%= rs.getString("gender") %></td>
                <td><%= rs.getDate("dob") %></td>
                <td><%= rs.getString("phone") %></td>
                <td><%= rs.getString("email") %></td>
                <td><%= rs.getString("aadhaar") %></td>
                <td><span class="badge bg-warning"><%= rs.getString("status") %></span></td>
                <td>
                    <button class="btn btn-accept btn-sm" onclick="updateStatus(<%= rs.getInt("id") %>, 'Accepted')">Accept</button>
                    <button class="btn btn-reject btn-sm" onclick="updateStatus(<%= rs.getInt("id") %>, 'Cancelled')">Reject</button>
                </td>
            </tr>
            <%
                    }
                    con.close();
                } catch (Exception e) {
                    e.printStackTrace();
                }
            %>

            </tbody>
        </table>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
