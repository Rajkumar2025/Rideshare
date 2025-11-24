package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;
import java.sql.*;

public final class completeride_jsp extends org.apache.jasper.runtime.HttpJspBase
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
      out.write("<html>\n");
      out.write("<head>\n");
      out.write("    <title>Complete Rides</title>\n");
      out.write("    <link rel=\"stylesheet\" href=\"https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css\">\n");
      out.write("    <style>\n");
      out.write("        body {\n");
      out.write("            font-family: Arial, sans-serif;\n");
      out.write("            background-color: #f8f9fa;\n");
      out.write("        }\n");
      out.write("        .container {\n");
      out.write("            margin-top: 30px;\n");
      out.write("        }\n");
      out.write("        .table th {\n");
      out.write("            background-color: #343a40;\n");
      out.write("            color: white;\n");
      out.write("        }\n");
      out.write("        .btn-complete {\n");
      out.write("            background-color: #007bff;\n");
      out.write("            color: white;\n");
      out.write("            border-radius: 5px;\n");
      out.write("            padding: 5px 12px;\n");
      out.write("            border: none;\n");
      out.write("        }\n");
      out.write("        .btn-complete:hover {\n");
      out.write("            background-color: #0056b3;\n");
      out.write("        }\n");
      out.write("    </style>\n");
      out.write("</head>\n");
      out.write("<body>\n");
      out.write("    <div class=\"container\">\n");
      out.write("        <h2 class=\"text-center mb-4\">Ridesharer Dashboard - Complete Ride</h2>\n");
      out.write("        \n");
      out.write("        ");
 
            String errorMsg = request.getParameter("error");
            if (errorMsg != null && !errorMsg.equals("null") && !errorMsg.isEmpty()) {
        
      out.write("\n");
      out.write("            <div class=\"alert alert-danger\">");
      out.print( errorMsg );
      out.write("</div>\n");
      out.write("        ");
 } 
      out.write("\n");
      out.write("\n");
      out.write("        <table class=\"table table-bordered\">\n");
      out.write("            <tr>\n");
      out.write("                <th>ID</th>\n");
      out.write("                <th>Name</th>\n");
      out.write("                <th>Phone</th>\n");
      out.write("                <th>Email</th>\n");
      out.write("                <th>Status</th>\n");
      out.write("                <th>Action</th>\n");
      out.write("            </tr>\n");
      out.write("            ");

                try {
                    Class.forName("com.mysql.jdbc.Driver");
                    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/safeo_cars", "root", "");
                    PreparedStatement stmt = con.prepareStatement("SELECT * FROM ridesharers WHERE status IN ('Accepted', 'Approved')");
                    ResultSet rs = stmt.executeQuery();

                    while (rs.next()) {
            
      out.write("\n");
      out.write("            <tr>\n");
      out.write("                <td>");
      out.print( rs.getString("ridesharer_id") );
      out.write("</td>\n");
      out.write("                <td>");
      out.print( rs.getString("name") );
      out.write("</td>\n");
      out.write("                <td>");
      out.print( rs.getString("phone") );
      out.write("</td>\n");
      out.write("                <td>");
      out.print( rs.getString("email") );
      out.write("</td>\n");
      out.write("                <td>\n");
      out.write("                    <span class=\"badge bg-success\">");
      out.print( rs.getString("status") );
      out.write("</span>\n");
      out.write("                </td>\n");
      out.write("                <td>\n");
      out.write("                    <form action=\"CompleteRideServlet\" method=\"post\">\n");
      out.write("    <input type=\"hidden\" name=\"ridesharer_id\" value=\"");
      out.print( rs.getString("id") );
      out.write("\">\n");
      out.write("    <button type=\"submit\" class=\"btn btn-primary\">Complete Ride</button>\n");
      out.write("</form>\n");
      out.write("                </td>\n");
      out.write("            </tr>\n");
      out.write("            ");

                    }
                    con.close();
                } catch (Exception e) {
            
      out.write("\n");
      out.write("                <tr><td colspan=\"6\" class=\"text-center text-danger\">Error: ");
      out.print( e.getMessage() );
      out.write("</td></tr>\n");
      out.write("            ");

                }
            
      out.write("\n");
      out.write("        </table>\n");
      out.write("    </div>\n");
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
