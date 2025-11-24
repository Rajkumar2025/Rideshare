<%-- 
    Document   : user_form
    Created on : 14 Mar, 2025, 11:59:33 AM
    Author     : DELL
--%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Insert Page</title>
        <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/css/bootstrap.min.css">
     <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
     <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/js/bootstrap.min.js"></script>
     <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha3/dist/js/bootstrap.bundle.min.js"></script>
    </head>
    <body>
      
        <div class="container">
            <h3 style="text-align:center;color:red;">ADD STUDENT</h3>
            <div class="row">
                <div class="col-md-3"></div>
                <div class="col-md-8"></div>
                <form method="post" action="upload"enctype="multipart/form-data">
      
                    <div class="form-group">
                        <label for="name">NAME</label>
                        <input type="text"name="name"class="form-control"placeholder="Enter your name"required>
                    </div>
                    <div class="form-group">
                        <label for="gender">GENDER</label>
                        <label for="Male"style="margin-left:50px">Male
                            <input type="radio"name="gender"id="Male"value="Male"required/></label>
                        <label for="Female"style="margin-left:100px">Female
                            <input type="radio"name="gender"id="Female"value="Female"required/></label>
                    </div>
                    <div class="form-group">
                         <label for="email">EMAIL</label>
                        <input type="email"name="email"class="form-control"placeholder="Enter your email"required>
                    </div>                   
                    <div class="form-group">
                        <label for="mobile">PHONE NO</label>
                         <input type="number"name="Phone"class="form-control"placeholder="Enter your phone no"required> 
                    </div>
                    <div class="form-group">
                         <label for="address">ADDRESS</label>
                         <input type="text"name="address"class="form-control"placeholder="Enter your Address"required>   
                    </div>
                    
                    <div class="form-group">
                        <label for="proof">PROOF</label>
                        <input type="file"name="proof" class="form-control"placeholder="upload your file"required>
                    </div>
                    <div class="form-group">
                         <label for="address">USERNAME</label>
                         <input type="text"name="username"class="form-control"placeholder="Enter your Address"required>   
                    </div>
                    <div class="form-group">
                         <label for="address">PASSWORD</label>
                         <input type="password"name="password"class="form-control"placeholder="Enter your Address"required>   
                    </div>
                    <div class="form-group">
                        <input type="Submit"name="add"class="btn-btn-success"value="register"/>
                    </div>
                    </div>   
                </form>
        </div>
    </body>
</html>