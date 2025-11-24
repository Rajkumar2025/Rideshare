/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
import java.io.*;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import javax.servlet.annotation.MultipartConfig;
import java.nio.file.Paths;

/**
 *
 * @author DELL
 */
@MultipartConfig(
fileSizeThreshold=1024*1024*2,
        maxFileSize=1024*1024*10,
        maxRequestSize=1024*1024*50
)
@WebServlet(urlPatterns = {"/Rideseekerregister"})
public class Rideseekerregister extends HttpServlet {
    private static final String Upload_Directory = "Images";
    protected void doPost(HttpServletRequest request,HttpServletResponse response)
            throws ServletException, IOException{
        String uploadPath = getServletContext().getRealPath("/")+Upload_Directory;
        
        File uploadDir = new File(uploadPath);
        if(! uploadDir.exists()){
            uploadDir.mkdir();
        }
     try{
         String nm,gen,em,phn,add,pwd;
         nm=request.getParameter("name");
          phn=request.getParameter("gender");
           em=request.getParameter("dob");
            gen=request.getParameter("phone");
             add=request.getParameter("email");
              pwd=request.getParameter("password");
              
              
               
               Part pro = request.getPart("aadhaar");
               String proName = Paths.get(pro.getSubmittedFileName()).getFileName().toString();
               
               if(!proName.isEmpty()){
                   String filePath = uploadPath+File.separator+proName;
                           pro.write(filePath);
                           response.setContentType("text/html");
                           PrintWriter out = response.getWriter();
                           
                           Class.forName("com.mysql.jdbc.Driver");
                           Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/safeo_cars","root","");
                           Statement st = con.createStatement();
                           String sql ="insert into rideseekers(name,gender,dob,phone,email,password,aadhaar)values('"+nm+"','"+phn+"','"+em+"','"+gen+"','"+add+"','"+pwd+"','"+proName+"');";
                           int i =st.executeUpdate(sql);
                           if(i!=0)
                               out.print("<script>"
                               +"alert('Inserted Successfully..!');"
                                       +"location.href='Rideseekersignup.jsp';"
                                       +"</script>"
                               );
               }}
               catch (Exception e) {
                       response.getWriter().println("<h3> upload failed:"+e.getMessage()+"</h3>");
               }
               }
      
    }