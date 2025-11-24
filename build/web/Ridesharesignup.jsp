<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<%
    String nextRideSharerId = "Ridesharer@001"; // Default ID

    try {
        Class.forName("com.mysql.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/safeo_cars", "root", "");

        String query = "SELECT ridesharer_id FROM ridesharers ORDER BY id DESC LIMIT 1";
        PreparedStatement ps = con.prepareStatement(query);
        ResultSet rs = ps.executeQuery();

        int nextId = 1;
        if (rs.next()) {
            String lastId = rs.getString("ridesharer_id");
            nextId = Integer.parseInt(lastId.split("@")[1]) + 1;
        }
        nextRideSharerId = String.format("Ridesharer@%03d", nextId);

        con.close();
    } catch (Exception e) {
        out.println("<h3 style='color:red;'>Error: " + e.getMessage() + "</h3>");
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Sign Up - Safeo Cars</title>

    <!-- Bootstrap 5 CSS -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            display: flex;
            flex-direction: column;
            min-height: 100vh;
            overflow-x: hidden;
        }

        .container {
            max-width: 1200px;
            margin: auto;
            width: 100%;
        }

        .signup-container {
            display: flex;
            align-items: center;
            justify-content: center;
            flex: 1;
            max-width: 600px;
            margin: auto;
            padding: 20px;
        }

        .sign-up-card {
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0px 0px 10px rgba(0, 0, 0, 0.1);
            width: 100%;
        }

        header {
            text-align: center;
            background-color: rgb(13, 73, 142);
            padding: 10px;
        }

        h1, h5 {
            color: white;
            font-family: cursive;
        }

        .navbar {
            background-color: rgb(74, 170, 211);
        }
        .navbar .nav-link {
            color: white;
        }
        .navbar .nav-link:hover {
            color: black;
            background-color: rgba(255, 255, 255, 0.3);
        }

        .btn-primary {
            background-color: #007bff;
            border: none;
            width: 100%;
        }

        .btn-primary:hover {
            background-color: #0056b3;
        }

        footer {
            background-color: black;
            color: white;
            text-align: center;
            padding: 10px 0;
        }
    </style>
</head>
<body>
    <header>
        <h1>Safeo Cars</h1> 
        <h5><sub>Powered by Loki's Automobiles</sub></h5>
    </header>

    <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
        <div class="container-fluid">
            <a class="navbar-brand" href="Proj.jsp">Safeo Cars</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav me-auto">
                    <li class="nav-item"><a class="nav-link active" href="Proj.jsp">Home</a></li>
                    <li class="nav-item"><a class="nav-link" href="About.jsp">About</a></li>
                </ul>
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown">Sign Up</a>
                        <ul class="dropdown-menu dropdown-menu-end">
                            <li><a class="dropdown-item" href="Ridesharesignup.jsp">Ride Sharer</a></li>
                            <li><a class="dropdown-item" href="Rideseekersignup.jsp">Ride Seeker</a></li>
                        </ul>
                    </li>
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown">Login</a>
                        <ul class="dropdown-menu dropdown-menu-end">
                            <li><a class="dropdown-item" href="Adminlog.jsp">Administrator</a></li>
                            <li><a class="dropdown-item" href="Ridesharer.jsp">Ride Sharer</a></li>
                            <li><a class="dropdown-item" href="Rideseeker.jsp">Ride Seeker</a></li>
                        </ul>
                    </li>
                </ul>
            </div>
        </div>
       
    </nav>

    <div class="container signup-container">
        <div class="sign-up-card">
            <h2 class="text-center">Sign Up for Ride Sharer</h2>
            <p class="text-center">Join Safeo Cars today!</p>
            <form  action="Rideshareregister" method="post" enctype="multipart/form-data">
                
                <div class="mb-3">
                    <label for="ridesharer_id" class="form-label">Ride Sharer ID:</label>
                    <input type="text" class="form-control" id="ridesharer_id" name="ridesharer_id" value="<%= nextRideSharerId %>" readonly required>
                </div>

                <div class="mb-3">
                    <label for="name" class="form-label">Name:</label>
                    <input type="text" class="form-control" id="name" name="name" required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Gender:</label>
                    <div class="d-flex justify-content-between">
                        <div>
                            <input type="radio" style="margin-left: 50px" name="gender" id="Male" value="Male" required>
                            <label for="Male">Male</label>
                        </div>
                        <div>
                            <input type="radio" name="gender" id="Female" value="Female" required>
                            <label for="Female">Female</label>
                        </div>
                    </div>
                </div>

                <div class="mb-3">
                    <label for="phone" class="form-label">Phone:</label>
                    <input type="text" class="form-control" id="phone" name="phone" required>
                </div>

                <div class="mb-3">
                    <label for="email" class="form-label">Email Address:</label>
                    <input type="email" class="form-control" id="email" name="email" required>
                </div>

                <div class="mb-3">
                    <label for="password" class="form-label">Password:</label>
                    <input type="password" class="form-control" id="password" name="password" required>
                </div>

                <div class="mb-3">
                    <label for="profile" class="form-label">Upload Profile</label>
                    <input type="file" class="form-control" id="profile" name="profile" accept=".pdf,.jpg,.jpeg,.png" required>
                </div>
                 <div class="mb-3">
                    <label for="aadhaar" class="form-label">Aadhaar</label>
                    <input type="file" class="form-control" id="aadhaar" name="aadhaar" accept=".pdf,.jpg,.jpeg,.png" required>
                </div>
                <button type="submit" class="btn btn-primary">Register</button>
            </form>
        </div>
    </div>

    <footer>
        <p>&copy; 2025 Safeo Cars. All rights reserved.</p>
    </footer>
</body>
</html>
