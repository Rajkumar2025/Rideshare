<%-- 
    Document   : Adminapproval
    Created on : 1 Apr, 2025, 10:19:05 AM
    Author     : DELL
--%>
<%@ page import="java.sql.*" %>
<html>
<head>
    <title>Admin Dashboard - Ridesharer Approvals</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f8f9fa;
        }
        .container {
            margin-top: 30px;
        }
        .table th {
            background-color: #343a40;
            color: white;
        }
        .btn-approve {
            background-color: #28a745;
            color: white;
            border-radius: 5px;
            padding: 5px 12px;
            border: none;
        }
        .btn-reject {
            background-color: #dc3545;
            color: white;
            border-radius: 5px;
            padding: 5px 12px;
            border: none;
        }
        .btn-approve:hover {
            background-color: #218838;
        }
        .btn-reject:hover {
            background-color: #c82333;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2 class="text-center mb-4">Admin Dashboard - Ridesharer Approvals</h2>
        <table class="table table-bordered">
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Phone</th>
                <th>Email</th>
                <th>Status</th>
                <th>Action</th>
            </tr>
            <%
                try {
                    Class.forName("com.mysql.cj.jdbc.Driver"); // Fixed Driver
                    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/safeo_cars", "root", "");
                    Statement stmt = con.createStatement();
                    ResultSet rs = stmt.executeQuery("SELECT * FROM ridesharers WHERE status = 'Pending'");

                    while (rs.next()) {
            %>
            <tr>
                <td><%= rs.getString("ridesharer_id") %></td>
                <td><%= rs.getString("name") %></td>
                <td><%= rs.getString("phone") %></td>
                <td><%= rs.getString("email") %></td>
                <td><span class="badge bg-warning text-dark">Pending</span></td>
                <td>
                    <form action="AdminApproveRidesharer" method="post" style="display: flex; gap: 10px;">
                        <input type="hidden" name="ridesharer_id" value="<%= rs.getString("ridesharer_id") %>">
                        <button type="submit" name="action" value="Approve" class="btn-approve">
                            Approve
                        </button>
                        <button type="submit" name="action" value="Reject" class="btn-reject">
                            Reject
                        </button>
                    </form>
                </td>
            </tr>
            <%
                    }
                    con.close();
                } catch (Exception e) {
                    out.println("Error: " + e.getMessage());
                }
            %>
        </table>
    </div>
</body>
</html>
