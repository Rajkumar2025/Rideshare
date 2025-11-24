<%-- 
    Document   : Rideseeker_dashboard
    Created on : 15 Mar, 2025, 11:27:17 AM
    Author     : DELL
--%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ride Seeker Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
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
    <!-- Sidebar -->
     <div id="sidebar">
        <h3 class="text-center">Rideseeker Dashboard</h3>
        <ul class="nav flex-column"><br>
            <li class="nav-item"><a class="nav-link" href="seekprofile.jsp">Profile</a></li>
            
            <li class="nav-item"><a class="nav-link" href="Rideseekview.jsp">Search Ride</a></li>
            <li class="nav-item"><a class="nav-link" href="#feedback">Feedback</a></li><br>
            <center><li><a href="Ridesharer.jsp" class="btn btn-danger">Logout</a></li></center>
        </ul>
    </div>
    
    <div id="content">
        <h2 class="text-center">Ride Seeker Dashboard</h2>
    </div>
</body>
</html>




