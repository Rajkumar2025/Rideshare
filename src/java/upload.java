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
@WebServlet(urlPatterns = {"/upload"})
public class upload extends HttpServlet {
    private static final String Upload_Directory = "Images";
    protected void doPost(HttpServletRequest request,HttpServletResponse response)
            throws ServletException, IOException{
        String uploadPath = getServletContext().getRealPath("/")+Upload_Directory;
        
        File uploadDir = new File(uploadPath);
        if(! uploadDir.exists()){
            uploadDir.mkdir();
        }
     try{
         String nm,gen,em,phn,add,un,pwd;
         nm=request.getParameter("name");
          phn=request.getParameter("Phone");
           em=request.getParameter("email");
            gen=request.getParameter("gender");
             add=request.getParameter("address");
              un=request.getParameter("username");
               pwd=request.getParameter("password");
               
               Part pro = request.getPart("proof");
               String proName = Paths.get(pro.getSubmittedFileName()).getFileName().toString();
               
               if(!proName.isEmpty()){
                   String filePath = uploadPath+File.separator+proName;
                           pro.write(filePath);
                           response.setContentType("text/html");
                           PrintWriter out = response.getWriter();
                           
                           Class.forName("com.mysql.jdbc.Driver");
                           Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/user_1","root","");
                           Statement st = con.createStatement();
                           String sql ="insert into reg(Name,Phone,Email,Gender,Address,Proof,Username,Password)values('"+nm+"','"+phn+"','"+em+"','"+gen+"','"+add+"','"+proName+"','"+un+"','"+pwd+"');";
                           int i =st.executeUpdate(sql);
                           if(i!=0)
                               out.print("<script>"
                               +"alert('Inserted Successfully..!');"
                                       +"location.href='user_form.jsp';"
                                       +"</script>"
                               );
               }}
               catch (Exception e) {
                       response.getWriter().println("le upload failed:"+e.getMessage()+"</h3>");
               }
               }
      
    }