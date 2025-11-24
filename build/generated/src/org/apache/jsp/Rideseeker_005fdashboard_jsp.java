package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;

public final class Rideseeker_005fdashboard_jsp extends org.apache.jasper.runtime.HttpJspBase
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
      out.write("<!DOCTYPE html>\n");
      out.write("<html lang=\"en\">\n");
      out.write("<head>\n");
      out.write("    <meta charset=\"UTF-8\">\n");
      out.write("    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n");
      out.write("    <title>Ride Seeker Dashboard</title>\n");
      out.write("    <link href=\"https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css\" rel=\"stylesheet\">\n");
      out.write("    <script src=\"https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js\"></script>\n");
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
      out.write("    <!-- Sidebar -->\n");
      out.write("     <div id=\"sidebar\">\n");
      out.write("        <h3 class=\"text-center\">Rideseeker Dashboard</h3>\n");
      out.write("        <ul class=\"nav flex-column\"><br>\n");
      out.write("            <li class=\"nav-item\"><a class=\"nav-link\" href=\"#profile\">Profile</a></li>\n");
      out.write("            \n");
      out.write("            <li class=\"nav-item\"><a class=\"nav-link\" href=\"Rideseekview.jsp\">Search Ride</a></li>\n");
      out.write("            <li class=\"nav-item\"><a class=\"nav-link\" href=\"#feedback\">Feedback</a></li><br>\n");
      out.write("            <center><li><a href=\"Ridesharer.jsp\" class=\"btn btn-danger\">Logout</a></li></center>\n");
      out.write("        </ul>\n");
      out.write("    </div>\n");
      out.write("    \n");
      out.write("    <div id=\"content\">\n");
      out.write("        <h2 class=\"text-center\">Ride Seeker Dashboard</h2>\n");
      out.write("    </div>\n");
      out.write("</body>\n");
      out.write("</html>\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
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
