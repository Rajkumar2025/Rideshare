<%@ page import="java.sql.*" %>

<%
    // Database Connection
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/safeo_cars", "root", "");

    // Fetch Ridesharers Data
    PreparedStatement ps = con.prepareStatement("SELECT * FROM ridesharers");
    ResultSet rs = ps.executeQuery();
%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Admin Dashboard</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>

  <!-- Sidebar Menu -->
  <div class="d-flex">
    <div class="sidebar bg-dark text-white p-3" style="width: 280px; height: 100vh;">
        <h3 class="text-center">Admin Dashboard</h3><br>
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
        
         <li class="nav-item">
          <a class="nav-link text-white" href="addapp.jsp">RideSeeker</a>
        </li>

        <br>
        <center> <a href="Rideseeker.jsp" class="btn btn-danger">Logout</a> </center>
      </ul>
    </div>

    <!-- Main Content -->
    <div class="container-fluid p-4">
      <h1 class="display-4">Admin Dashboard</h1>
      <p>Welcome to your Admin dashboard. From here, you can manage your requests, and view your profile.</p>
      
      
    </div>
  </div>

  <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.6/dist/umd/popper.min.js"></script>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.min.js"></script>

</body>
</html>
