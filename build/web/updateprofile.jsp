<%-- 
    Document   : updateprofile
    Created on : 29 Mar, 2025, 11:08:31 AM
    Author     : DELL
--%>
<%@ page import="java.sql.*, java.io.*, javax.servlet.*, javax.servlet.http.*, javax.servlet.annotation.MultipartConfig" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<% 
    request.setCharacterEncoding("UTF-8");

    // Get ridesharer ID from session
    String ridesharerId = (String) session.getAttribute("ridesharer_id");

    if (ridesharerId == null || ridesharerId.isEmpty()) {
        out.println("Error: Ridesharer ID is missing!");
        return;
    }

    Part filePart = request.getPart("profile");

    if (filePart == null || filePart.getSize() == 0) {
        out.println("Error: No file selected!");
        return;
    }

    String fileName = filePart.getSubmittedFileName();

    if (fileName == null || fileName.isEmpty()) {
        out.println("Error: Invalid file name!");
        return;
    }

    // Save file to uploads directory
    String uploadPath = "C:/uploads/";
    File uploadDir = new File(uploadPath);
    if (!uploadDir.exists()) {
        uploadDir.mkdir();
    }

    String filePath = uploadPath + fileName;
    filePart.write(filePath);

    // Store file path in the database
    try (Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/safeo_cars", "root", "")) {
        Class.forName("com.mysql.jdbc.Driver");

        String query = "UPDATE ridesharers SET profile=? WHERE ridesharer_id=?";
        try (PreparedStatement pst = con.prepareStatement(query)) {
            pst.setString(1, fileName);
            pst.setString(2, ridesharerId);

            int updated = pst.executeUpdate();
            if (updated > 0) {
                response.sendRedirect("profile.jsp?success=Profile updated successfully");
            } else {
                out.println("Error updating profile!");
            }
        }
    } catch (Exception e) {
        out.println("Database Error: " + e.getMessage());
    }
%>
