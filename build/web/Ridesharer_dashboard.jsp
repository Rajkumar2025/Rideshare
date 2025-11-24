<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Rideshare Dashboard</title>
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
        <h3 class="text-center">Ridesharer Dashboard</h3>
        <ul class="nav flex-column"><br>
            <li class="nav-item"><a class="nav-link" href="profile.jsp">Profile</a></li>
            <li class="nav-item dropdown">
          <a class="nav-link dropdown-toggle text-white" href="#" id="navbarDropdown" role="button" data-bs-toggle="dropdown" aria-expanded="false">
            Vehicle details
          </a>
          <ul class="dropdown-menu" aria-labelledby="navbarDropdown">
            <li><a class="dropdown-item" href="new_vehicle_details.jsp">New</a></li>
            <li><a class="dropdown-item" href="Vehicle_Existing_table.jsp">Existing</a></li>
          </ul>
        </li>
        <li class="nav-item dropdown">
          <a class="nav-link dropdown-toggle text-white" href="#" id="navbarDropdown" role="button" data-bs-toggle="dropdown" aria-expanded="false">
            Share a ride
          </a>
          <ul class="dropdown-menu" aria-labelledby="navbarDropdown">
            <li><a class="dropdown-item" href="ride_req.jsp">New</a></li>
            <li><a class="dropdown-item" href="view_rideseek.jsp">Existing</a></li>
          </ul>
        </li>
             
             <li class="nav-item"><a class="nav-link" href="#feedback">Feedback</a></li><br>
            <center><li> <a href="Ridesharer.jsp"class="btn btn-danger" >Logout</a></li></center>
        </ul>
    </div>

    <!-- Main Content -->
    <div id="content">
        <h2 class="text-center">Rideshare Dashboard</h2>


        <!-- Ride Request Form -->
        <div id="request" class="card p-4 mb-4">
            <h4>Request a Ride</h4>
            <form action="RideSharer_dashboard1.jsp" method="post">
                 <div class="mb-3">
                    <label for="name" class="form-label">Name</label>
                    <input type="text" class="form-control" id="name" name="name" required>
                </div>
                <div class="mb-3">
                    <label for="pickup" class="form-label">Pickup Location</label>
                    <input type="text" class="form-control" id="pickup" name="pickup_location" required>
                </div>
                <div class="mb-3">
                    <label for="destination" class="form-label">Destination</label>
                    <input type="text" class="form-control" id="destination" name="destination" required>
                </div>
                <div class="mb-3">
                    <label for="price" class="form-label">Price</label>
                    <input type="number" class="form-control" id="price" name="price" required>
                </div>
                 <div class="mb-3">
                    <label for="time" class="form-label">Pickup Time</label>
                    <input type="time" class="form-control" id="time" name="pickup_time" required>
                </div>
                <div class="mb-3">
                    <label for="timing" class="form-label">Reaching Time</label>
                    <input type="time" class="form-control" id="timing" name="reaching_time" required>
                </div>
                <div class="mb-3">
                    <label for="No_of_seat" class="form-label">No of seat</label>
                    <input type="number" class="form-control" id="No_of_seat" name="No_of_seat" required>
                </div>
                
                <button type="submit" class="btn btn-primary">Request Ride</button>
            </form>

        </div>

        </div>
    </div>
</body>
</html>
