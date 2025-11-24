<%-- 
    Document   : emailform.jsp
    Created on : 17 Mar, 2025, 10:38:32 AM
    Author     : DELL
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Email</title>
    </head>
    <body>
        <h1>Send Email</h1>
        
        
        <form action="Send_Email_Servlet" method="post">
            To: <input type="email" name="to" required><br><br>
            subject: <input type="text" name="subject" required> <br><br>
            Message: <textarea name ="message" required></textarea><br><br>
            <input type="submit" value="send Email">
        </form>
    </body>
</html>
