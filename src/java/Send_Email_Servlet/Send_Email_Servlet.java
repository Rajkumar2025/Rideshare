/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package Send_Email_Servlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.Properties;
import javax.mail.*;
import javax.mail.internet.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 *
 * @author DELL
 */
@WebServlet(name = "Send_Email_Servlet", urlPatterns = {"/Send_Email_Servlet"})
public class Send_Email_Servlet extends HttpServlet {
    private static final String SMTP_HOST = "smtp.gmail.com";
    private static final String SMTP_PORT = "587";
    private static final String SENDER_EMAIL = "j.rajkumar2881@gmail.com";
    private static final String SENDER_PASSWORD ="fzqa ouuv unoe fyfv";
    protected void doPost(HttpServletRequest request,HttpServletResponse response)
            throws ServletException, IOException {
        String to = request.getParameter("to");
        String subject = request.getParameter("subject");
        String messageText = request.getParameter("message");
        
        Properties props = new Properties();
        props.put ("mail.smtp.auth","true");
        props.put ("mail.smtp.starttls.enable", "true");
        props.put ("mail.smtp.host", SMTP_HOST);
        props.put ("mail.smtp.port", SMTP_PORT);
        
//        Additional Required Properties
                props.put ("mail.smtp.ssl.trust","smtp.gmail.com");
                props.put("mail.smtp.ssl.protocols","TLSv1.2");
                
                // Authentication with email server
                Session session = Session.getInstance(props, new Authenticator (){
                protected PasswordAuthentication getPasswordAuthentication(){
                    return new PasswordAuthentication (SENDER_EMAIL, SENDER_PASSWORD);
                }
        });
        try{
            Message message = new MimeMessage(session);
            message.setFrom (new InternetAddress (SENDER_EMAIL));
            message.setRecipients (Message.RecipientType.TO,InternetAddress.parse(to));
            message.setSubject (subject);
            message.setText (messageText);

            Transport.send(message);

            response.setContentType ("text/html");
            PrintWriter out = response.getWriter();
            out.println("<h3>Email sent successfully to "+ to + "!</h3>");
            out.println("<a href='emailform.jsp'>Send another email</a>");

} 
                catch (MessagingException e){
            throw new RuntimeException(e);

    

}
}
}