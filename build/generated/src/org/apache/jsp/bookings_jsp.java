package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;
import java.sql.*;

public final class bookings_jsp extends org.apache.jasper.runtime.HttpJspBase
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
      response.setContentType("text/html;charset=UTF-8");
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
      out.write("    <title>Rideshare Dashboard</title>\n");
      out.write("    <link rel=\"stylesheet\" href=\"https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css\">\n");
      out.write("    <style>\n");
      out.write("        body {\n");
      out.write("            display: flex;\n");
      out.write("            height: 100vh;\n");
      out.write("        }\n");
      out.write("        #sidebar {\n");
      out.write("            width: 250px;\n");
      out.write("            height: 100vh;\n");
      out.write("            background: #343a40;\n");
      out.write("            color: white;\n");
      out.write("            padding-top: 20px;\n");
      out.write("            position: fixed;\n");
      out.write("            display: flex;\n");
      out.write("            flex-direction: column;\n");
      out.write("            justify-content: space-between;\n");
      out.write("        }\n");
      out.write("        #sidebar .nav {\n");
      out.write("            flex-grow: 1;\n");
      out.write("        }\n");
      out.write("        #content {\n");
      out.write("            margin-left: 260px;\n");
      out.write("            padding: 20px;\n");
      out.write("            width: 100%;\n");
      out.write("        }\n");
      out.write("        .nav-link {\n");
      out.write("            color: white;\n");
      out.write("            transition: background 0.3s ease-in-out, padding-left 0.3s;\n");
      out.write("        }\n");
      out.write("        .nav-link:hover {\n");
      out.write("            background: #495057;\n");
      out.write("            padding-left: 15px;\n");
      out.write("        }\n");
      out.write("        /* Neat Logout Button */\n");
      out.write("        .logout-btn {\n");
      out.write("            width: 90%;\n");
      out.write("            margin: 10px auto;\n");
      out.write("            padding: 10px;\n");
      out.write("            background: #dc3545;\n");
      out.write("            color: white;\n");
      out.write("            text-decoration: none;\n");
      out.write("            text-align: center;\n");
      out.write("            border-radius: 5px;\n");
      out.write("            font-weight: bold;\n");
      out.write("            transition: all 0.3s ease-in-out;\n");
      out.write("        }\n");
      out.write("        .logout-btn:hover {\n");
      out.write("            background: #b02a37;\n");
      out.write("        }\n");
      out.write("        /* Responsive adjustments */\n");
      out.write("        @media (max-width: 768px) {\n");
      out.write("            #sidebar {\n");
      out.write("                width: 200px;\n");
      out.write("            }\n");
      out.write("            #content {\n");
      out.write("                margin-left: 210px;\n");
      out.write("            }\n");
      out.write("        }\n");
      out.write("    </style>\n");
      out.write("</head>\n");
      out.write("<body>\n");
      out.write("    <div id=\"sidebar\">\n");
      out.write("        <div>\n");
      out.write("            <h4 class=\"text-center\">Ride Seeker Dashboard</h4>\n");
      out.write("            <ul class=\"nav flex-column\"><br>\n");
      out.write("                <li class=\"nav-item\"><a class=\"nav-link\" href=\"Rideseekview.jsp\">Search Rides</a></li>\n");
      out.write("                <li class=\"nav-item\"><a class=\"nav-link\" href=\"./bookings.jsp\">My bookings</a></li><br>\n");
      out.write("                <center><li> <a href=\"Rideseeker.jsp\"class=\"btn btn-danger\" >Logout</a></li></center>\n");
      out.write("            </ul>\n");
      out.write("        </div>\n");
      out.write("    </div>\n");
      out.write("\n");
      out.write("<div class=\"container mt-5 d-flex flex-column align-items-center\">\n");
      out.write("    <h2 class=\"text-center \">Booked Rides</h2>\n");
      out.write("\n");
      out.write("    <h4 class=\"text-success text-center mb-4\">Accepted Rides</h4>\n");
      out.write("\n");
      out.write("    <div class=\"w-75\">\n");
      out.write("        <table class=\"table table-bordered text-center\">\n");
      out.write("            <thead class=\"table-success\">\n");
      out.write("                <tr>\n");
      out.write("                    <th>Ride ID</th>\n");
      out.write("                    <th>Rider Name</th>\n");
      out.write("                    <th>Pickup Location</th>\n");
      out.write("                    <th>Destination</th>\n");
      out.write("                    <th>Time</th>\n");
      out.write("                    <th>Status</th>\n");
      out.write("                </tr>\n");
      out.write("            </thead>\n");
      out.write("            <tbody>\n");
      out.write("                ");

                    Connection con = null;
                    Statement stmt = null;
                    ResultSet rs = null;

                    try {
                        Class.forName("com.mysql.jdbc.Driver");
                        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/safeo_cars", "root", "");
                        stmt = con.createStatement();
                        rs = stmt.executeQuery("SELECT * FROM rideSharedb WHERE status='Accepted'");
//                        rs=stmt.executeQuery("DELETE *FROM ridesharedb WHERE satus='Cancelled'");
                        while (rs.next()) {
                
      out.write("\n");
      out.write("                <tr>\n");
      out.write("                    <td>");
      out.print( rs.getInt("ride_id") );
      out.write("</td>\n");
      out.write("                    <td>");
      out.print( rs.getString("name") );
      out.write("</td>\n");
      out.write("                    <td>");
      out.print( rs.getString("pickup_location") );
      out.write("</td>\n");
      out.write("                    <td>");
      out.print( rs.getString("destination") );
      out.write("</td>\n");
      out.write("                    <td>");
      out.print( rs.getString("pickup_time") );
      out.write("</td>\n");
      out.write("                    <td><span class=\"badge bg-success\">Accepted</span></td>\n");
      out.write("                    <!--<td><span class=\"badge bg-success\">Cancelled<</span></td>-->\n");
      out.write("                </tr>\n");
      out.write("                ");

                        }
                    } catch (Exception e) {
                        e.printStackTrace();
                    } finally {
                        if (rs != null) rs.close();
                        if (stmt != null) stmt.close();
                        if (con != null) con.close();
                    }
                
      out.write("\n");
      out.write("            </tbody>\n");
      out.write("        </table>\n");
      out.write("    </div>\n");
      out.write("    \n");
      out.write("</div>\n");
      out.write("\n");
      out.write("      \n");
      out.write("</body>\n");
      out.write("</html>");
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
