<%-- 
    Document   : Ridesharer
    Created on : 13 Mar, 2025, 12:36:27 PM
    Author     : DELL
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Rideseeker</title>
    <link
      rel="stylesheet"
     <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

    <style>
      body {
        font-family: Arial, sans-serif;
        background-color: #f4f4f4;
      }
          header {
            text-align: center;
            background-color: rgb(13, 73, 142);
            
            padding: 10px;
        }
        h1,h5{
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
      .login-container {
        max-width: 400px;
        background: white;
        padding: 20px;
        border-radius: 8px;
        margin: 50px auto;
        box-shadow: 0px 0px 10px rgba(0, 0, 0, 0.1);
      }
      .btn-login {
        background-color: #007bff;
        color: white;
        width: 100%;
        padding: 10px;
        border: none;
        border-radius: 5px;
        cursor: pointer;
      }
      .btn-login:hover {
        background-color: #0056b3;
      }
      .error-message {
        color: red;
        text-align: center;
      }
      .success-message {
        color: green;
        text-align: center;
      }
    </style>
  </head>

  <body>
    <header>
       <h1>
        Safeo Cars
       </h1>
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

    <div class="login-container">
      <h2 class="text-center">Ride Sharer Login</h2>
      <form  action="./Ridesharer1.jsp">
        <div class="form-group">
          <label for="username">Username:</label>
          <input
            type="text"
            class="form-control"
            id="username"
            name="username"
            placeholder="Enter username"
            required />
        </div>

        <div class="form-group">
          <label for="password">Password:</label>
          <input
            type="password"
            class="form-control"
            id="password"
            name="password"
            placeholder="Enter password"
            required />
        </div>

        <button  class="btn-login">
          Login
        </button>
      </form>

    </div>


  </body>
</html>
