<%-- 
    Document   : Adminlog
    Created on : 13 Mar, 2025, 12:31:23 PM
    Author     : DELL
--%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ride Share</title>
    
    <!-- Bootstrap 5 CSS -->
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
            color: white;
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
        }
          h1,h5{
            color: white;
            font-family: cursive;
         
        }
        .btn-login:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>
    <header>
        <h1>Safeo Cars</h1>
       <h5><sub>Powered by Loki's Automobiles</sub></h5>
    </header>

    <!-- Navbar -->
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

    <!-- Login Form -->
    <div class="login-container">
        <h2 class="text-center">Administrator Login</h2>
        <form id="adminLoginForm" action="Admindash.jsp" onsubmit="return adminLogin()">
            <div class="mb-3">
                <label for="username" class="form-label">Username:</label>
                <input type="text" class="form-control" id="username" required>
            </div>
            <div class="mb-3">
                <label for="password" class="form-label">Password:</label>
                <input type="password" class="form-control" id="password" required>
            </div>
            <button type="submit" class="btn btn-login">Login</button>
        </form>
        <p id="loginMessage" class="text-danger text-center"></p>
    </div>

    <script>
        function adminLogin() {
            const username = document.getElementById("username").value;
            const password = document.getElementById("password").value;
            const messageElement = document.getElementById("loginMessage");
            
            if (username === "admin" && password === "password") {
                messageElement.classList.remove("text-danger");
                messageElement.classList.add("text-success");
                messageElement.innerHTML = "Login successful!";
                return true;
            } else {
                messageElement.classList.add("text-danger");
                messageElement.innerHTML = "Invalid username or password!";
                return false;
            }
        }
    </script>
</body>
</html>