package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;
import java.sql.*;
import javax.servlet.http.HttpSession;

public final class seekprofile_jsp extends org.apache.jasper.runtime.HttpJspBase
    implements org.apache.jasper.runtime.JspSourceDependent {

  private static final JspFactory _jspxFactory = JspFactory.getDefaultFactory();

  private static java.util.List<String> _jspx_dependants;

  private org.glassfish.jsp.api.ResourceInjector _jspx_resourceInjector;

  public java.util.List<String> getDependants() {
    return _jspx_dependants;
  }

  public void _jspService(HttpServletRequest request, HttpServletResponse response)
        throws java.io.IOException, ServletException {

    PageContext pageContext = null;
    HttpSession session = null;
    ServletContext application = null;
    ServletConfig config = null;
    JspWriter out = null;
    Object page = this;
    JspWriter _jspx_out = null;
    PageContext _jspx_page_context = null;

    try {
      response.setContentType("text/html");
      pageContext = _jspxFactory.getPageContext(this, request, response,
      			null, true, 8192, true);
      _jspx_page_context = pageContext;
      application = pageContext.getServletContext();
      config = pageContext.getServletConfig();
      session = pageContext.getSession();
      out = pageContext.getOut();
      _jspx_out = out;
      _jspx_resourceInjector = (org.glassfish.jsp.api.ResourceInjector) application.getAttribute("com.sun.appserv.jsp.resource.injector");

      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("<!DOCTYPE html>\n");
      out.write("<html>\n");
      out.write("<head>\n");
      out.write("    <title>RideSeeker Profile</title>\n");
      out.write("    <style>\n");
      out.write("        body {\n");
      out.write("            font-family: Arial, sans-serif;\n");
      out.write("            margin: 0;\n");
      out.write("            padding: 0;\n");
      out.write("            background-image: url(\"img/background.jpg\");\n");
      out.write("            background-size: cover;\n");
      out.write("            background-position: center;\n");
      out.write("            background-repeat: no-repeat;\n");
      out.write("            height: 100vh;\n");
      out.write("            display: flex;\n");
      out.write("            justify-content: center;\n");
      out.write("            align-items: center;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .profile-container {\n");
      out.write("            background-color: rgba(255, 255, 255, 0.95);\n");
      out.write("            padding: 40px;\n");
      out.write("            border-radius: 15px;\n");
      out.write("            width: 400px;\n");
      out.write("            text-align: center;\n");
      out.write("            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .profile-pic {\n");
      out.write("            width: 120px;\n");
      out.write("            height: 120px;\n");
      out.write("            border-radius: 50%;\n");
      out.write("            object-fit: cover;\n");
      out.write("            border: 3px solid #ccc;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .btn {\n");
      out.write("            margin-top: 15px;\n");
      out.write("            padding: 10px 20px;\n");
      out.write("            background-color: #007bff;\n");
      out.write("            color: white;\n");
      out.write("            border: none;\n");
      out.write("            border-radius: 5px;\n");
      out.write("            cursor: pointer;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .btn:hover {\n");
      out.write("            background-color: #0056b3;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .modal {\n");
      out.write("            display: none;\n");
      out.write("            position: fixed;\n");
      out.write("            z-index: 1;\n");
      out.write("            left: 0;\n");
      out.write("            top: 0;\n");
      out.write("            width: 100%;\n");
      out.write("            height: 100%;\n");
      out.write("            background-color: rgba(0, 0, 0, 0.4);\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .modal-content {\n");
      out.write("            background-color: white;\n");
      out.write("            padding: 20px;\n");
      out.write("            margin: 15% auto;\n");
      out.write("            width: 30%;\n");
      out.write("            text-align: center;\n");
      out.write("            border-radius: 10px;\n");
      out.write("        }\n");
      out.write("    </style>\n");
      out.write("    <script>\n");
      out.write("        function openProfileDialog() {\n");
      out.write("            document.getElementById(\"profileDialog\").style.display = \"block\";\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        function closeProfileDialog() {\n");
      out.write("            document.getElementById(\"profileDialog\").style.display = \"none\";\n");
      out.write("        }\n");
      out.write("    </script>\n");
      out.write("</head>\n");
      out.write("<body>\n");

    String seekerId = (String) session.getAttribute("rideseeker_id");
    if (seekerId == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String profileImage = "default.jpg";
    String name = "", email = "", phone = "";

    try {
        Class.forName("com.mysql.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/safeo_cars", "root", "");
        PreparedStatement pst = con.prepareStatement("SELECT profile, name, email, phone FROM rideseekers WHERE rideseeker_id = ?");
        pst.setString(1, seekerId);
        ResultSet rs = pst.executeQuery();

        if (rs.next()) {
            profileImage = rs.getString("profile") != null ? rs.getString("profile") : "default.jpg";
            name = rs.getString("name");
            email = rs.getString("email");
            phone = rs.getString("phone");
        }

        rs.close();
        pst.close();
        con.close();
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }

      out.write("\n");
      out.write("\n");
      out.write("<div class=\"profile-container\">\n");
      out.write("    <img src=\"uploads/");
      out.print( profileImage );
      out.write("\" class=\"profile-pic\" alt=\"Profile Picture\">\n");
      out.write("    <h3>");
      out.print( name );
      out.write("</h3>\n");
      out.write("    <p>Email: ");
      out.print( email );
      out.write("</p>\n");
      out.write("    <p>Phone: ");
      out.print( phone );
      out.write("</p>\n");
      out.write("    <button class=\"btn\" onclick=\"openProfileDialog()\">Upload New Photo</button>\n");
      out.write("</div>\n");
      out.write("\n");
      out.write("<div id=\"profileDialog\" class=\"modal\">\n");
      out.write("    <div class=\"modal-content\">\n");
      out.write("        <h3>Upload Profile Picture</h3>\n");
      out.write("        <form action=\"UpdateSeekerProfileServlet\" method=\"post\" enctype=\"multipart/form-data\">\n");
      out.write("            <input type=\"hidden\" name=\"rideseeker_id\" value=\"");
      out.print( seekerId );
      out.write("\">\n");
      out.write("            <input type=\"file\" name=\"profile\" required><br><br>\n");
      out.write("            <input type=\"submit\" value=\"Upload\" class=\"btn\">\n");
      out.write("            <br><br>\n");
      out.write("            <button type=\"button\" class=\"btn\" onclick=\"closeProfileDialog()\">Cancel</button>\n");
      out.write("        </form>\n");
      out.write("    </div>\n");
      out.write("</div>\n");
      out.write("</body>\n");
      out.write("</html>\n");
    } catch (Throwable t) {
      if (!(t instanceof SkipPageException)){
        out = _jspx_out;
        if (out != null && out.getBufferSize() != 0)
          out.clearBuffer();
        if (_jspx_page_context != null) _jspx_page_context.handlePageException(t);
        else throw new ServletException(t);
      }
    } finally {
      _jspxFactory.releasePageContext(_jspx_page_context);
    }
  }
}
